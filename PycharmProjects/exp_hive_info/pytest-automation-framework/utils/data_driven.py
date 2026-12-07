import json
import yaml
import pandas as pd
import inspect
from typing import Any, Dict, List, Union
from pathlib import Path
from utils.logger import logger

class DataDriver:
    """数据驱动测试工具类"""
    
    @staticmethod
    def load_test_data(file_path: str, data_format: str = None) -> List[Dict[str, Any]]:
        """
        加载测试数据
        
        Args:
            file_path: 数据文件路径
            data_format: 数据格式 (auto, json, yaml, excel, csv)
        
        Returns:
            测试数据列表
        """
        if data_format is None or data_format == 'auto':
            # 自动检测文件格式
            if file_path.endswith('.json'):
                data_format = 'json'
            elif file_path.endswith(('.yaml', '.yml')):
                data_format = 'yml'
            elif file_path.endswith(('.xlsx', '.xls')):
                data_format = 'excel'
            elif file_path.endswith('.csv'):
                data_format = 'csv'
            else:
                raise ValueError(f"无法自动识别文件格式: {file_path}")
        
        try:
            if data_format == 'json':
                return DataDriver._load_json(file_path)
            elif data_format == 'yml':
                return DataDriver._load_yaml(file_path)
            elif data_format == 'excel':
                return DataDriver._load_excel(file_path)
            elif data_format == 'csv':
                return DataDriver._load_csv(file_path)
            else:
                raise ValueError(f"不支持的数据格式: {data_format}")
        except Exception as e:
            logger.error(f"加载测试数据失败: {file_path}, 错误: {e}")
            raise
    
    @staticmethod
    def _load_json(file_path: str) -> List[Dict[str, Any]]:
        """加载JSON格式测试数据"""
        with open(file_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        if isinstance(data, dict):
            # 如果是字典，转换为列表格式
            return [data]
        elif isinstance(data, list):
            return data
        else:
            raise ValueError("JSON数据格式不正确，应为字典或列表")
    
    @staticmethod
    def _load_yaml(file_path: str) -> List[Dict[str, Any]]:
        """加载YAML格式测试数据"""
        with open(file_path, 'r', encoding='utf-8') as f:
            data = yaml.safe_load(f)
        
        if isinstance(data, dict):
            return [data]
        elif isinstance(data, list):
            return data
        else:
            raise ValueError("YAML数据格式不正确，应为字典或列表")
    
    @staticmethod
    def _load_excel(file_path: str) -> List[Dict[str, Any]]:
        """加载Excel格式测试数据"""
        try:
            df = pd.read_excel(file_path)
            # 将DataFrame转换为字典列表
            return df.to_dict('records')
        except Exception as e:
            logger.error(f"读取Excel文件失败: {e}")
            raise
    
    @staticmethod
    def _load_csv(file_path: str) -> List[Dict[str, Any]]:
        """加载CSV格式测试数据"""
        try:
            df = pd.read_csv(file_path)
            return df.to_dict('records')
        except Exception as e:
            logger.error(f"读取CSV文件失败: {e}")
            raise
    
    @staticmethod
    def data_driven(file_path: str, data_format: str = None, 
                   data_key: str = None, test_ids: List[str] = None):
        """
        数据驱动装饰器
        
        Args:
            file_path: 数据文件路径
            data_format: 数据格式
            data_key: 数据键名（用于从数据中提取特定部分）
            test_ids: 测试ID列表（用于pytest参数化显示）
        """
        def decorator(test_func):
            # 加载测试数据
            test_data = DataDriver.load_test_data(file_path, data_format)
            
            # 如果指定了data_key，从数据中提取
            if data_key and test_data and isinstance(test_data[0], dict):
                test_data = [item.get(data_key, {}) for item in test_data]
            
            # 生成测试ID
            if test_ids is None:
                test_ids = []
                for i, data in enumerate(test_data):
                    if isinstance(data, dict) and 'test_id' in data:
                        test_ids.append(data['test_id'])
                    elif isinstance(data, dict) and 'username' in data:
                        test_ids.append(f"user_{data['username']}")
                    else:
                        test_ids.append(f"test_case_{i+1}")
            
            # 使用pytest参数化
            import pytest
            return pytest.mark.parametrize("test_data", test_data, ids=test_ids)(test_func)
        
        return decorator
    
    @staticmethod
    def excel_driven(file_path: str, sheet_name: str = None, test_ids: List[str] = None):
        """Excel数据驱动装饰器"""
        def decorator(test_func):
            try:
                if sheet_name:
                    df = pd.read_excel(file_path, sheet_name=sheet_name)
                else:
                    df = pd.read_excel(file_path)
                
                test_data = df.to_dict('records')
                
                # 生成测试ID
                if test_ids is None:
                    test_ids = []
                    for i, data in enumerate(test_data):
                        if 'test_id' in data:
                            test_ids.append(str(data['test_id']))
                        elif 'username' in data:
                            test_ids.append(f"user_{data['username']}")
                        else:
                            test_ids.append(f"row_{i+1}")
                
                import pytest
                return pytest.mark.parametrize("test_data", test_data, ids=test_ids)(test_func)
            
            except Exception as e:
                logger.error(f"Excel数据驱动失败: {e}")
                raise
        
        return decorator

# 便捷函数
data_driven = DataDriver.data_driven
excel_driven = DataDriver.excel_driven