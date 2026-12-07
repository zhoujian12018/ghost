import openpyxl
from .logger import logger

class ExcelReader:
    def __init__(self, file_path):
        self.file_path = file_path
        self.workbook = None
        self._load_workbook()
    
    def _load_workbook(self):
        try:
            self.workbook = openpyxl.load_workbook(self.file_path)
            logger.info(f"Excel文件加载成功: {self.file_path}")
        except Exception as e:
            logger.error(f"Excel文件加载失败: {e}")
            raise
    
    def read_sheet(self, sheet_name, has_header=True):
        """读取指定sheet的数据"""
        try:
            sheet = self.workbook[sheet_name]
            data = []
            
            for i, row in enumerate(sheet.iter_rows(values_only=True)):
                if has_header and i == 0:
                    headers = row
                    continue
                if has_header:
                    row_data = dict(zip(headers, row))
                else:
                    row_data = list(row)
                data.append(row_data)
            
            logger.info(f"读取sheet '{sheet_name}' 成功，共 {len(data)} 行数据")
            return data
        except Exception as e:
            logger.error(f"读取sheet失败: {e}")
            raise
    
    def get_sheet_names(self):
        """获取所有sheet名称"""
        return self.workbook.sheetnames
    
    def close(self):
        """关闭工作簿"""
        if self.workbook:
            self.workbook.close()