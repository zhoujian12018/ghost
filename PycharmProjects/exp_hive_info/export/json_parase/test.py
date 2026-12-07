import re


def main(arg1: str) -> dict:
    sql_pattern = r'--\s*优化后SQL\s*(.*?)\s*建议索引[:：]'
    index_pattern = r'建议索引[:：]\s*(.*?)(?:```|$)'

    # 提取优化后的 SQL（非贪婪匹配）
    sql_match = re.search(sql_pattern, arg1, re.DOTALL)
    optimized_sql = sql_match.group(1).strip() if sql_match else None
    # 提取建议索引之后的内容
    index_match = re.search(index_pattern, arg1, re.DOTALL)
    index_suggestion = index_match.group(1).strip() if index_match else None
    if optimized_sql:
        return {
            "optimized_sql": optimized_sql,
            "index_suggestion": index_suggestion, "msg": "拆分成功",
        }

def remove_zhidaole_sections(text):
    pattern = r'优化后SQL.*?建议索引'
    return re.sub(pattern, '', text, flags=re.DOTALL)

agr1 = "<think>\n我们已知原SQL和表结构，以及已知问题。根据要求，我们需要优化SQL，保持语义一致，优先使用索引扫描，避免在WHERE子句中对字段使用函数，必要时建议添加索引。\n 已知问题：{{text}}\n\n 步骤：\n 1. 分析原SQL，理解其语义。\n 2. 根据已知问题，检查是否存在索引使用不当、WHERE子句中使用函数等问题。\n 3. 考虑如何重写SQL以避免已知问题，同时保持语义不变。\n 4. 检查表结构，看是否有合适的索引，如果没有，则建议添加索引。\n 5. 输出优化后的SQL以及建议的索引（如果有必要）。\n\n 注意：由于我们不知道具体的表结构和原SQL，这里只能根据一般情况给出示例。但根据题目，我们会有具体的输入。\n\n 假设输入：\n  原SQL：SELECT * FROM orders WHERE DATE_FORMAT(create_time, '%Y-%m') = '2023-10';\n  表结构：orders (id INT, create_time DATETIME, ...)\n  已知问题：在WHERE子句中对create_time字段使用了DATE_FORMAT函数，导致无法使用索引。\n\n 优化思路：\n  避免在WHERE子句中对字段使用函数，我们可以将条件改写为范围查询。\n  例如：WHERE create_time >= '2023-10-01 00:00:00' AND create_time < '2023-11-01 00:00:00'\n\n 同时，如果表orders的create_time字段没有索引，我们可以建议添加索引。\n\n 输出格式：\n```sql\n-- 优化后SQL\nSELECT * FROM orders WHERE create_time >= '2023-10-01 00:00:00' AND create_time < '2023-11-01 00:00:00';\n建议索引：\nALTER TABLE orders ADD INDEX idx_create_time (create_time);\n```\n\n 但是，实际中我们可能遇到更复杂的情况，比如：\n   - 原SQL中使用了多个条件，我们需要综合考虑索引设计。\n   - 可能已经存在索引，但需要调整SQL以利用索引。\n\n 由于我们不知道具体的输入，这里只能给出一个通用的处理流程。\n\n 现在，我们根据实际输入进行优化。\n\n 注意：实际输入会通过变量{{sql}}, {{schema}}, {{text}}传入。\n\n 开始优化：\n</think>\n```sql\n-- 优化后SQL\n{{optimized_sql}}\n```\n\n建议索引：\n```sql\n{{index_suggestions}}\n```\n\n**优化说明：**\n1. **索引优化**：{{index_reason}}\n2. **函数处理**：{{function_reason}}\n3. **语义保持**：{{semantic_reason}}\n4. **性能提升**：{{performance_improvement}}"

a = main(agr1)
print(a)
