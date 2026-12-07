a = []
tb = open('_show_databases__202112201509.txt','r')
for line in tb:
    print(line)
    line = line.strip('\n')
    a.append(line)
tb.close()
with open('del.hql',mode='w',encoding='utf-8') as f:
    for table_name in a:
        cmd = 'grant select on database {0} to user kyadmin;\n'.format(table_name)
        f.write(cmd)
    f.close()
