import json
from typing import List, Dict, Any, Optional


class DataQueryBuilder:
    """数据查询参数构建器"""

    def __init__(self):
        self.datamap = {
            "body": {
                "page": 1,
                "pageSize": 10,
                "filters": []
            },
            "header": {
                "channelNo": "",
                "seqNo": "",
                "tableCode": ""
            }
        }

    def set_header(self, channel_no: str, seq_no: str, table_code: str) -> 'DataQueryBuilder':
        """设置header参数"""
        self.datamap["header"] = {
            "channelNo": channel_no,
            "seqNo": seq_no,
            "tableCode": table_code
        }
        return self

    def set_pagination(self, page: int, page_size: int) -> 'DataQueryBuilder':
        """设置分页参数"""
        self.datamap["body"]["page"] = page
        self.datamap["body"]["pageSize"] = page_size
        return self

    def add_filter(self, column_name: str, filter_type: str, values: list) -> 'DataQueryBuilder':
        """添加过滤器"""
        filter_item = {
            "columnName": column_name,
            "filterType": filter_type,
            "values": values
        }
        self.datamap["body"]["filters"].append(filter_item)
        return self

    def add_filters_from_config(self, filters_config: list) -> 'DataQueryBuilder':
        """从配置添加多个过滤器 - 数据驱动支持"""
        for filter_config in filters_config:
            self.add_filter(
                filter_config['column_name'],
                filter_config['filter_type'],
                filter_config['values']
            )
        return self

    def clear_filters(self) -> 'DataQueryBuilder':
        """清空所有过滤器"""
        self.datamap["body"]["filters"] = []
        return self

    def build(self) -> dict:
        """构建最终的参数"""
        return self.datamap.copy()

