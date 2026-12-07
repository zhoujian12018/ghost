import openpyxl
import os

test_file = os.path.join(os.path.dirname(__file__), "bigdata_cxw_workflow_two_20241121_build1.xlsx")

class gettestdata:

    def testdemo(self,sheet):
        datasource = []
        for i in range(2, sheet.max_row + 1):
            item = {}
            if sheet.cell(i, 1).value is not None and sheet.cell(i, 5).value!='移除':
                item['id'] = sheet.cell(i, 1).value
                item['logic'] = sheet.cell(i, 3).value
                item["up_type"] = sheet.cell(i, 5).value
                datasource.append(item)

        return datasource

    def test01(self):
        wb = openpyxl.load_workbook(test_file)
        sheet = wb['Sheet1']
        datasource = self.testdemo(sheet)
        return datasource

    def writeback(self,sheet,test_id,test_result):
        wb = openpyxl.load_workbook(test_file)
        sheet = wb[sheet]
        sheet.cell(test_id , 10).value = test_result
        wb.save(os.path.join(test_file))