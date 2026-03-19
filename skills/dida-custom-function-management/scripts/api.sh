#!/bin/bash
# 嘀嗒自定义函数管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/custom/function/${ID}"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/custom/function/save"
    ;;
  publish)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/custom/function/publish/${ID}"
    ;;
  unpublish)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/custom/function/unPublish/${ID}"
    ;;
  delete)
    ID="${2:?请提供函数ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/custom/function/${ID}"
    ;;
  list)
    GROUP_ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/custom/function/list/group/${GROUP_ID}"
    ;;
  published)
    curl -s "${HEADERS[@]}" "${BASE_URL}/custom/function/publish/list"
    ;;
  group-save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/custom/function/group/save"
    ;;
  group-delete)
    ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/custom/function/group/${ID}"
    ;;
  group-get)
    ID="${2:?请提供分组ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/custom/function/group/${ID}"
    ;;
  group-list)
    curl -s "${HEADERS[@]}" "${BASE_URL}/custom/function/group/list"
    ;;
  *)
    echo "嘀嗒自定义函数管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "函数操作:"
    echo "  get <id>          获取函数详情"
    echo "  save <json>       保存函数"
    echo "  publish <id>      发布函数"
    echo "  unpublish <id>    取消发布"
    echo "  delete <id>       删除函数"
    echo "  list <groupId>    按分组查询"
    echo "  published         获取已发布列表"
    echo ""
    echo "分组操作:"
    echo "  group-save <json>   保存分组"
    echo "  group-delete <id>   删除分组"
    echo "  group-get <id>      获取分组详情"
    echo "  group-list          获取所有分组"
    ;;
esac
