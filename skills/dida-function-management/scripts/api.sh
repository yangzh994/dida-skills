#!/bin/bash
# 嘀嗒函数管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/function/${ID}"
    ;;
  list)
    COMPONENT_ID="${2:?请提供组件ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/function/list/${COMPONENT_ID}"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/function/save"
    ;;
  delete)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/function/${ID}"
    ;;
  refresh-output)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/function/refreshOutput/${ID}"
    ;;
  export)
    COMPONENT_ID="${2:?请提供组件ID}"
    curl -s "${HEADERS[@]}" -o "functions_${COMPONENT_ID}.json" "${BASE_URL}/function/export/${COMPONENT_ID}"
    echo "已导出到 functions_${COMPONENT_ID}.json"
    ;;
  import)
    FILE="${2:?请提供JSON文件路径}"
    COMPONENT_ID="${3:?请提供组件ID}"
    curl -s -H "Authorization: Bearer $TOKEN" -F "file=@${FILE}" -F "componentId=${COMPONENT_ID}" "${BASE_URL}/function/import"
    ;;
  plus-output)
    ID="${2:?请提供Plus函数ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/function/plus/output/${ID}"
    ;;
  plus-output-save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/function/plus/output/save"
    ;;
  *)
    echo "嘀嗒函数管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  get <id>                          获取函数详情"
    echo "  list <componentId>                获取组件下的函数列表"
    echo "  save <json>                       保存函数"
    echo "  delete <id>                       删除函数"
    echo "  refresh-output <id>               刷新函数输出"
    echo "  export <componentId>              导出函数"
    echo "  import <file> <componentId>       导入函数"
    echo "  plus-output <id>                  获取Plus函数输出"
    echo "  plus-output-save <json>           保存Plus函数输出"
    ;;
esac
