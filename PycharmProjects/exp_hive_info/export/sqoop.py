import re

with open('sqoop_bill_bs_middle_risk_q_ecds_linkup_ivr.sh','r+',encoding='utf-8') as f:
    sqoop_info = f.read()
    if 'jdbc:mysql:' in sqoop_info:
        pattern = r'--connect\s+(jdbc:[^ ]+)'
        match = re.search(pattern, sqoop_info)
        if match:
            url = match.group()
            print(url)