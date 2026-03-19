#!/bin/bash
# 嘀嗒事件触发 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  start)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/event/start"
    ;;
  *)
    echo "嘀嗒事件触发 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  start <json>    触发流程启动事件"
    echo ""
    echo "示例:"
    echo "  bash api.sh start '{\"flowId\":123,\"payload\":{\"key\":\"value\"}}'"
    ;;
esac
