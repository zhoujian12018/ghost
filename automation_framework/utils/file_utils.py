import csv
import os
import json
import yaml
import pandas as pd
from typing import List, Dict, Any, Optional, Union
from pathlib import Path
from .logger import logger


class FileUtils:
    """文件操作工具类"""

    @staticmethod
    def get_data_dir() -> Path:
        """获取数据目录的绝对路径"""
        current_file = Path(__file__).absolute()
        data_dir = current_file.parent.parent / 'data'

        if not data_dir.exists():
            data_dir.mkdir(parents=True, exist_ok=True)
            logger.info(f"创建数据目录: {data_dir}")

        return data_dir

    @staticmethod
    def get_data_file_path(filename: str, project_name: str = None,
                           data_type: str = 'test_data') -> str:
        """获取数据文件的完整路径"""
        data_dir = FileUtils.get_data_dir()

        path_parts = []
        if project_name:
            path_parts.append(project_name)
        if data_type:
            path_parts.append(data_type)
        path_parts.append(filename)

        data_path = data_dir.joinpath(*path_parts)
        data_path.parent.mkdir(parents=True, exist_ok=True)

        logger.info(f"数据文件路径: {data_path}")
        return str(data_path)

    @staticmethod
    def detect_project_from_test_file(test_file_path: str = None) -> str:
        """从测试文件路径自动检测项目名称"""
        if test_file_path is None:
            import inspect
            frame = inspect.currentframe()
            try:
                for i in range(3):
                    frame = frame.f_back
                    if frame is None:
                        break
                    test_file_path = frame.f_code.co_filename
                    if 'test' in test_file_path and test_file_path.endswith('.py'):
                        break
            finally:
                del frame

        if test_file_path:
            test_path = Path(test_file_path)
            parts = test_path.parts
            if 'testcases' in parts:
                idx = parts.index('testcases')
                if idx + 1 < len(parts):
                    return parts[idx + 1]

        return 'common'

    @staticmethod
    def parse_json_string(value: Any) -> Any:
        """
        尝试将字符串解析为 JSON 对象（dict 或 list）
        如果不是字符串或解析失败，返回原值
        """
        if isinstance(value, str):
            try:
                parsed = json.loads(value)
                # 如果解析结果是 dict 或 list，则返回解析后的结果
                if isinstance(parsed, (dict, list)):
                    return parsed
            except json.JSONDecodeError:
                pass
        return value

    @staticmethod
    def _get_excel_engine(file_path: str) -> str:
        """
        根据文件扩展名获取 Excel 引擎
        """
        ext = Path(file_path).suffix.lower()
        if ext == '.xlsx':
            return 'openpyxl'
        elif ext == '.xls':
            return 'xlrd'
        else:
            # 默认使用 openpyxl，如果失败则尝试其他
            return 'openpyxl'

    @staticmethod
    def load_yaml_test_data(filename: str, project_name: str = None,
                            data_type: str = 'test_data',
                            auto_detect_project: bool = True,
                            create_sample: bool = True) -> List[Dict[str, Any]]:
        """
        加载YAML测试数据

        Args:
            filename: 文件名
            project_name: 项目名称
            data_type: 数据类型
            auto_detect_project: 是否自动检测项目
            create_sample: 文件不存在时是否创建示例

        Returns:
            测试数据列表
        """
        if auto_detect_project and project_name is None:
            project_name = FileUtils.detect_project_from_test_file()

        file_path = FileUtils.get_data_file_path(filename, project_name, data_type)

        try:
            if not os.path.exists(file_path):
                if create_sample:
                    logger.warning(f"YAML文件不存在，将创建示例文件: {file_path}")
                    FileUtils.create_sample_yaml_file(file_path, project_name)
                    with open(file_path, 'r', encoding='utf-8') as f:
                        data = yaml.safe_load(f)
                else:
                    logger.error(f"YAML文件不存在: {file_path}")
                    return FileUtils.get_default_test_cases()
            else:
                with open(file_path, 'r', encoding='utf-8') as f:
                    data = yaml.safe_load(f)

            if data is None:
                logger.warning(f"YAML文件为空: {file_path}")
                return []

            return data if isinstance(data, list) else [data]

        except Exception as e:
            logger.error(f"加载YAML文件失败: {e}")
            return FileUtils.get_default_test_cases()

    @staticmethod
    def load_excel_test_data(filename: str, project_name: str = None,
                             data_type: str = 'test_data',
                             sheet_name: str = None,
                             auto_detect_project: bool = True,
                             create_sample: bool = True,
                             string_columns: List[str] = None) -> List[Dict[str, Any]]:
        """
        加载Excel测试数据

        Args:
            filename: 文件名
            project_name: 项目名称
            data_type: 数据类型
            sheet_name: sheet名称，None表示加载第一个sheet
            auto_detect_project: 是否自动检测项目
            create_sample: 文件不存在时是否创建示例
            string_columns: 需要强制作为字符串读取的列名列表

        Returns:
            测试数据列表
        """
        if auto_detect_project and project_name is None:
            project_name = FileUtils.detect_project_from_test_file()

        file_path = FileUtils.get_data_file_path(filename, project_name, data_type)

        try:
            if not os.path.exists(file_path):
                if create_sample:
                    logger.warning(f"Excel文件不存在，将创建示例文件: {file_path}")
                    FileUtils.create_sample_excel_file(file_path, sheet_name)
                    # 创建后重新加载
                    return FileUtils.load_excel_test_data(
                        filename, project_name, data_type, sheet_name, False, False, string_columns
                    )
                else:
                    logger.error(f"Excel文件不存在: {file_path}")
                    return FileUtils.get_default_test_cases()

            # 自动检测引擎
            engine = FileUtils._get_excel_engine(file_path)

            # 尝试加载Excel数据
            df = None
            engines_to_try = [engine]

            # 如果首选引擎不是 openpyxl，也尝试 openpyxl（有些 .xls 文件可能被错误地标记）
            if engine != 'openpyxl' and 'openpyxl' not in engines_to_try:
                engines_to_try.append('openpyxl')
            # 如果首选引擎不是 xlrd，也尝试 xlrd
            if engine != 'xlrd' and 'xlrd' not in engines_to_try:
                engines_to_try.append('xlrd')

            for eng in engines_to_try:
                try:
                    logger.info(f"尝试使用引擎 {eng} 加载 Excel 文件: {file_path}")

                    # 构建 dtype 参数，将指定列强制为字符串
                    dtype_dict = {}
                    if string_columns:
                        for col in string_columns:
                            dtype_dict[col] = str

                    if sheet_name:
                        df = pd.read_excel(file_path, sheet_name=sheet_name, engine=eng,
                                           dtype=dtype_dict if dtype_dict else None)
                    else:
                        df = pd.read_excel(file_path, engine=eng, dtype=dtype_dict if dtype_dict else None)
                    logger.info(f"成功使用引擎 {eng} 加载 Excel 文件")
                    break
                except Exception as e:
                    logger.warning(f"使用引擎 {eng} 加载失败: {e}")
                    continue

            if df is None:
                raise ValueError(f"所有引擎都尝试失败，无法加载 Excel 文件: {file_path}")

            # 处理空数据
            if df.empty:
                logger.warning(f"Excel文件为空: {file_path}")
                return []

            # 将DataFrame转换为字典列表
            test_data = df.to_dict('records')

            # 处理NaN值，转换为None，并尝试解析JSON字符串
            for record in test_data:
                for key, value in record.items():
                    if pd.isna(value):
                        record[key] = None
                    else:
                        # 尝试解析可能的JSON字符串（例如 filters 字段）
                        record[key] = FileUtils.parse_json_string(value)

            logger.info(f"从Excel加载了 {len(test_data)} 条测试数据")
            return test_data

        except Exception as e:
            logger.error(f"加载Excel文件失败: {e}")
            return FileUtils.get_default_test_cases()

    @staticmethod
    def load_csv_test_data(filename: str, project_name: str = None, data_type: str = 'test_data',
                           separator: str = ',', encoding: str = 'auto',
                           auto_detect_project: bool = True,
                           create_sample: bool = True) -> List[Dict[str, Any]]:
        """
        加载CSV测试数据，支持多种编码格式自动检测

        Args:
            filename: 文件名
            project_name: 项目名称
            data_type: 数据类型
            separator: 分隔符
            encoding: 'auto' 表示自动检测，'gbk' 表示使用GBK编码
            auto_detect_project: 是否自动检测项目
            create_sample: 文件不存在时是否创建示例

        Returns:
            测试数据列表
        """
        if auto_detect_project and project_name is None:
            project_name = FileUtils.detect_project_from_test_file()

        file_path = FileUtils.get_data_file_path(filename, project_name, data_type)

        try:
            if not os.path.exists(file_path):
                if create_sample:
                    logger.warning(f"CSV文件不存在，将创建示例文件: {file_path}")
                    FileUtils.create_sample_csv_file(file_path, separator)
                    # 创建后重新加载
                    return FileUtils.load_csv_test_data(
                        filename, project_name, data_type, separator, encoding, False, False
                    )
                else:
                    logger.error(f"CSV文件不存在: {file_path}")
                    return FileUtils.get_default_test_cases()

            # 如果指定了编码，直接使用
            if encoding != 'auto':
                encodings_to_try = [encoding]
            else:
                # 自动检测编码，尝试多种常见编码
                encodings_to_try = ['utf-8', 'gbk', 'gb2312', 'gb18030', 'big5', 'latin-1']

            for enc in encodings_to_try:
                try:
                    with open(file_path, 'r', encoding=enc, newline='') as file:
                        reader = csv.DictReader(file, delimiter=separator)
                        data = [dict(row) for row in reader]

                        # 处理数据：解析JSON字符串
                        processed_data = []
                        for record in data:
                            processed_record = {}
                            for key, value in record.items():
                                if value is None or value == '':
                                    processed_record[key] = None
                                else:
                                    processed_record[key] = FileUtils.parse_json_string(value)
                            processed_data.append(processed_record)

                        logger.info(f"成功加载CSV文件: {file_path} (编码: {enc}, 记录数: {len(processed_data)})")
                        return processed_data
                except UnicodeDecodeError as e:
                    logger.warning(f"编码 {enc} 解码失败: {e}")
                    continue

            raise ValueError(f"无法读取CSV文件: {file_path}")

        except Exception as e:
            logger.error(f"加载CSV文件失败: {e}")
            return FileUtils.get_default_test_cases()

    @staticmethod
    def create_sample_yaml_file(file_path: str, project_name: str = None) -> None:
        """创建示例YAML数据文件"""
        sample_data = [
            {
                "test_id": "sample_1",
                "description": f"示例测试用例 - {project_name or 'common'}",
                "project": project_name or "common",
                "note": "这是一个自动生成的示例文件"
            }
        ]

        with open(file_path, 'w', encoding='utf-8') as f:
            yaml.dump(sample_data, f, allow_unicode=True, indent=2)

        logger.info(f"已创建示例YAML文件: {file_path}")

    @staticmethod
    def create_sample_excel_file(file_path: str, sheet_name: str = None) -> None:
        """创建示例Excel数据文件"""
        sample_data = {
            'test_id': ['sample_1', 'sample_2'],
            'description': [f'示例测试用例1', f'示例测试用例2'],
            'project': ['sample_project', 'sample_project'],
            'note': ['这是一个自动生成的示例文件', '这是一个自动生成的示例文件']
        }

        df = pd.DataFrame(sample_data)

        # 确保目录存在
        Path(file_path).parent.mkdir(parents=True, exist_ok=True)

        # 写入Excel
        with pd.ExcelWriter(file_path, engine='openpyxl') as writer:
            if sheet_name:
                df.to_excel(writer, sheet_name=sheet_name, index=False)
            else:
                df.to_excel(writer, index=False)

        logger.info(f"已创建示例Excel文件: {file_path}")

    @staticmethod
    def create_sample_csv_file(file_path: str, separator: str = ',') -> None:
        """创建示例CSV数据文件"""
        sample_data = {
            'test_id': ['sample_1', 'sample_2'],
            'description': ['示例测试用例1', '示例测试用例2'],
            'project': ['sample_project', 'sample_project'],
            'note': ['这是一个自动生成的示例文件', '这是一个自动生成的示例文件']
        }

        df = pd.DataFrame(sample_data)

        # 确保目录存在
        Path(file_path).parent.mkdir(parents=True, exist_ok=True)

        # 写入CSV
        df.to_csv(file_path, sep=separator, index=False, encoding='utf-8-sig')

        logger.info(f"已创建示例CSV文件: {file_path}")

    @staticmethod
    def get_default_test_cases() -> List[Dict[str, Any]]:
        """获取默认测试用例"""
        return [{"test_id": "default", "description": "默认测试用例"}]


# 便捷函数
get_data_file_path = FileUtils.get_data_file_path
load_yaml_test_data = FileUtils.load_yaml_test_data
load_excel_test_data = FileUtils.load_excel_test_data
load_csv_test_data = FileUtils.load_csv_test_data