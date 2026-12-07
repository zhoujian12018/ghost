import pandas as pd
import json

df = pd.read_excel('风险sql.xlsx')


def extract_rule_describe(cell):
    if pd.isna(cell):
        return ""
    else:
        data = json.loads(cell)
        descs = [item.get("ruleDescribe", "") for item in data if isinstance(item, dict)]
        print(descs)
        return json.dumps(descs, ensure_ascii=False)


new_values = df.iloc[:, 3].apply(extract_rule_describe)

df.iloc[:, 3] = new_values

df.to_excel('output.xlsx', index=False)
