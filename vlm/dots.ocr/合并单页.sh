#!/bin/bash

# 脚本名称: merge_nohf_pages.sh
# 功能: 拼接 page_1_nohf.md 到 page_70_nohf.md 成一个完整 Markdown 文件
# 作者: Assistant
# 日期: 2026-02-03

set -e  # 遇到错误立即退出（但我们会用条件判断避免因文件缺失退出）

ROOT="义务教育初中物理课程标准"
OUTPUT_FILE="义务教育初中物理课程标准_完整版.md"
START_PAGE=1
END_PAGE=70
MISSING_PAGES=()

# 清空或创建输出文件
> "$OUTPUT_FILE"

echo "🚀 开始拼接文件（page_${START_PAGE} 到 page_${END_PAGE}）..."

for ((i=START_PAGE; i<=END_PAGE; i++)); do
    FILE="${ROOT}/义务教育初中物理课程标准_page_${i}_nohf.md"
    if [ -f "$FILE" ]; then
        # 添加分页注释（可选，便于调试或阅读）
        echo "<!-- Page ${i} -->" >> "$OUTPUT_FILE"
        cat "$FILE" >> "$OUTPUT_FILE"
        # 可选：在每页后加两个换行，避免段落粘连
        echo -e "\n\n" >> "$OUTPUT_FILE"
    else
        MISSING_PAGES+=($i)
    fi
done

# 输出结果摘要
echo "✅ 拼接完成！输出文件: $OUTPUT_FILE"

if [ ${#MISSING_PAGES[@]} -gt 0 ]; then
    echo "⚠️  警告：以下页面文件缺失（已跳过）:"
    printf '  %s\n' "${MISSING_PAGES[@]}"
else
    echo "🎉 所有页面（${START_PAGE}-${END_PAGE}）均已成功拼接！"
fi
