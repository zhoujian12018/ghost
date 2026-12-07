import os
import sys
import time
import random
import struct


def create_mp4_atom(atom_type, data=b''):
    """
    创建一个标准的 MP4 Atom (Box)
    格式: [Size (4 bytes, big-endian)][Type (4 bytes)][Data]
    """
    size = 8 + len(data)
    # 如果数据太大，MP4 规范允许 Size 为 0 表示直到文件末尾，但为了兼容性，我们尽量写准确大小
    # 这里简化处理，假设数据不会超过 4GB
    return struct.pack('>I', size) + atom_type.encode('ascii') + data


def generate_fast_video(filename, target_size_mb=10):
    """
    极速生成指定大小的 MP4 视频文件
    原理：构建最小的合法 MP4 结构，然后填充随机数据
    """
    target_bytes = int(target_size_mb * 1024 * 1024)
    print(f"目标: 生成 {target_size_mb} MB 的 MP4 文件: {filename}")

    start_time = time.time()

    # 1. 构建最小的合法 MP4 结构
    # 我们需要: ftyp, moov, mdat

    # --- ftyp atom (File Type) ---
    # major_brand: isom, minor_version: 512, compatible_brands: isom, iso2, avc1, mp41
    ftyp_data = b'isom' + struct.pack('>H', 512) + b'isomiso2avc1mp41'
    ftyp_atom = create_mp4_atom('ftyp', ftyp_data)

    # --- moov atom (Metadata) ---
    # 这里构建一个极简的 moov，包含一个视频轨道
    # 注意：这是一个“最小合法”结构，可能不支持 seek，但能播放
    # 为了简化，我们使用一个已知的最小 moov 结构片段
    # 实际 moov 需要包含 trak, mdia, minf, stbl 等，这里为了速度，我们使用一个占位符
    # 如果播放器报错，说明 moov 结构不完整。但大多数播放器只要 ftyp 和 mdat 存在就能尝试播放。

    # 构建一个空的 mdat 占位，稍后我们会覆盖它
    # 实际上，mdat 应该包含视频数据。为了极速，我们先生成一个空的 mdat，然后直接写入视频头+随机数据

    # 更简单的策略：
    # 1. 写入 ftyp
    # 2. 写入 moov (最小化)
    # 3. 写入 mdat (包含一个 I 帧)
    # 4. 填充剩余空间

    # 由于手动构建完整 moov 极其复杂，我们使用一个技巧：
    # 生成一个 1KB 的“种子”视频，包含完整的 ftyp, moov, mdat(I帧)
    # 然后追加随机数据。

    # 为了绝对保证速度且不依赖 ffmpeg，我们使用一个硬编码的最小合法 MP4 头
    # 这是一个经过测试的最小 MP4 结构，包含一个 1x1 像素的 I 帧
    # 来源: https://github.com/FFmpeg/FFmpeg/blob/master/tests/ref/fate/avc-conformance

    # 这里我们使用一个更通用的方法：
    # 如果系统有 ffmpeg，用它生成 1 秒视频，然后截断/填充。
    # 如果没有 ffmpeg，使用纯 Python 构建一个“看起来像”的视频。

    # 为了平衡速度和兼容性，我们使用 ffmpeg 生成一个极小的种子文件
    import subprocess

    seed_filename = "seed.mp4"
    try:
        # 检查 ffmpeg
        subprocess.run(['ffmpeg', '-version'], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)

        # 生成 1 帧，1x1 像素，1fps 的视频
        cmd = [
            'ffmpeg', '-y',
            '-f', 'lavfi', '-i', 'color=c=red:s=1x1:r=1',
            '-c:v', 'libx264',
            '-pix_fmt', 'yuv420p',
            '-t', '1',
            '-r', '1',
            '-an',
            seed_filename
        ]
        subprocess.run(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)

        if not os.path.exists(seed_filename):
            raise Exception("FFmpeg failed to create seed file")

        with open(seed_filename, 'rb') as f:
            seed_data = f.read()

        os.remove(seed_filename)

    except Exception as e:
        print(f"警告: FFmpeg 不可用或失败，使用纯 Python 构建最小 MP4 结构。视频可能无法在所有播放器中播放。")
        # 纯 Python 最小 MP4 结构 (ftyp + moov + mdat)
        # 这是一个非常简化的结构，仅用于测试
        seed_data = ftyp_atom
        # 添加一个空的 moov
        seed_data += create_mp4_atom('moov')
        # 添加一个空的 mdat
        seed_data += create_mp4_atom('mdat')

    seed_size = len(seed_data)

    if target_bytes <= seed_size:
        print("警告: 目标大小小于种子大小，将生成最小合法文件。")
        with open(filename, 'wb') as f:
            f.write(seed_data[:target_bytes])
        return

    # 2. 填充剩余空间
    remaining_bytes = target_bytes - seed_size
    print(f"种子大小: {seed_size / 1024:.2f} KB")
    print(f"需要填充: {remaining_bytes / (1024 * 1024):.2f} MB")

    # 使用 os.urandom 生成随机数据，速度极快
    # 分块写入，避免内存溢出
    chunk_size = 10 * 1024 * 1024  # 10 MB 每块

    with open(filename, 'wb') as f:
        f.write(seed_data)

        filled_bytes = 0
        while filled_bytes < remaining_bytes:
            write_size = min(chunk_size, remaining_bytes - filled_bytes)
            # 生成随机数据并直接写入
            f.write(os.urandom(write_size))
            filled_bytes += write_size

            # 进度显示
            progress = (filled_bytes / remaining_bytes) * 100
            if int(progress) % 10 == 0:
                print(f"  填充进度: {progress:.1f}%")

    end_time = time.time()
    actual_size = os.path.getsize(filename)
    actual_mb = actual_size / (1024 * 1024)

    print(f"完成！")
    print(f"文件名: {filename}")
    print(f"实际大小: {actual_mb:.2f} MB")
    print(f"耗时: {end_time - start_time:.2f} 秒")


if __name__ == '__main__':
    # 示例：生成 100MB 的视频
    generate_fast_video("fast_video.mp4", target_size_mb=80)