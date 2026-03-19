#!/bin/bash
# 嘀嗒组件分组管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get)
    ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/${ID}"
    ;;
  list)
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/list"
    ;;
  search)
    NAME="${2:?请提供分组名称}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/list/name?name=${NAME}"
    ;;
  grouped)
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/grouped"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/component/group/save"
    ;;
  delete)
    ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/component/group/${ID}"
    ;;
  *)
    echo "嘀嗒组件分组管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  get <id>          获取分组详情"
    echo "  list              获取所有分组列表"
    echo "  search <name>     按名称搜索分组"
    echo "  grouped           获取分组聚合视图"
    echo "  save <json>       保存分组"
    echo "  delete <id>       删除分组"
    ;;
esac
