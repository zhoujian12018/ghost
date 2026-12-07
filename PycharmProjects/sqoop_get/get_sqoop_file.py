import os
from git import Repo, GitCommandError


def update_or_clone_repo(repo_url, repo_dir, target_dir):
    # 检查仓库是否存在
    if os.path.exists(repo_dir) and os.path.isdir(os.path.join(repo_dir, '.git')):
        print("仓库已存在，正在更新...")
        try:
            repo = Repo(repo_dir)
            # 确保在主干分支上
            if 'main' in repo.heads:
                branch_name = 'main'
            elif 'master' in repo.heads:
                branch_name = 'master'
            else:
                raise ValueError("找不到主干分支")

            repo.git.checkout(branch_name)
            print(f"切换到 {branch_name} 分支")

            # 拉取最新更改
            origin = repo.remotes.origin
            origin.pull()
            print("仓库更新完成")
        except GitCommandError as e:
            print(f"Git 操作失败: {e}")
    else:
        print("仓库不存在，正在克隆...")
        try:
            # 克隆仓库并初始化稀疏检出
            repo = Repo.init(repo_dir)
            origin = repo.create_remote('origin', repo_url)
            origin.fetch()

            # 设置稀疏检出模式
            with open(os.path.join(repo_dir, '.git', 'info', 'sparse-checkout'), 'w') as f:
                f.write(target_dir + '\n')

            repo.git.config('core.sparseCheckout', 'true')
            repo.git.checkout('master')

            # 拉取指定目录的内容
            origin.pull()

            print("仓库克隆并稀疏检出完成")
        except GitCommandError as e:
            print(f"Git 操作失败: {e}")

repo_url = 'http://10.2.10.22/bigdata/fmbank-bigdata-dw-hive.git'
repo_dir = './temp_repo'
target_dir = 'hive/script/hql/smart/dv/sqoop/'  # 相对于仓库根目录的目标目录

update_or_clone_repo(repo_url, repo_dir, target_dir)
