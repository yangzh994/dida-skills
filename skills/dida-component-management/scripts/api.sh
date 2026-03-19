#!/bin/bash
# 嘀嗒组件管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  list-group)
    GROUP="${2:?请提供分组(trigger/action)}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/list/${GROUP}"
    ;;
  list)
    NAME="${2:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/list?name=${NAME}"
    ;;
  get)
    ID="${2:?请提供组件ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/${ID}"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/component/save"
    ;;
  delete)
    ID="${2:?请提供组件ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/component/${ID}"
    ;;
  group-save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/component/group/save"
    ;;
  group-delete)
    ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/component/group/${ID}"
    ;;
  group-get)
    ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/${ID}"
    ;;
  group-list)
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/list"
    ;;
  group-search)
    NAME="${2:?请提供分组名称}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/list/name?name=${NAME}"
    ;;
  grouped)
    curl -s "${HEADERS[@]}" "${BASE_URL}/component/group/grouped"
    ;;
  *)
    echo "嘀嗒组件管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "组件操作:"
    echo "  list-group <group>  按分组查询(trigger/action)"
    echo "  list [name]         按名称查询"
    echo "  get <id>            获取详情"
    echo "  save <json>         保存组件"
    echo "  delete <id>         删除组件"
    echo ""
    echo "分组操作:"
    echo "  group-save <json>   保存分组"
    echo "  group-delete <id>   删除分组"
    echo "  group-get <id>      获取分组详情"
    echo "  group-list          获取所有分组"
    echo "  group-search <name> 按名称查询分组"
    echo "  grouped             获取分组后的组件树"
    ;;
esac
