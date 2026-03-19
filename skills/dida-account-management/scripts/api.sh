#!/bin/bash
# 嘀嗒账户管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  list)
    PROJECT_ID="${2:?请提供项目ID}"
    COMPONENT_ID="${3:?请提供组件ID}"
    TITLE="${4:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/account/list/${PROJECT_ID}/${COMPONENT_ID}?title=${TITLE}"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/account"
    ;;
  save-extend)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/account/extend/save"
    ;;
  form)
    COMPONENT_ID="${2:?请提供组件ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/account/${COMPONENT_ID}"
    ;;
  edit)
    COMPONENT_ID="${2:?请提供组件ID}"
    ACCOUNT_ID="${3:?请提供账户ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/account/${COMPONENT_ID}/${ACCOUNT_ID}"
    ;;
  *)
    echo "嘀嗒账户管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  list <projectId> <componentId> [title]  获取账号列表"
    echo "  save <json>                              保存账户"
    echo "  save-extend <json>                       保存账户(扩展)"
    echo "  form <componentId>                       获取账户表单定义"
    echo "  edit <componentId> <accountId>            获取账户编辑信息"
    ;;
esac
