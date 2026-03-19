#!/bin/bash
# 嘀嗒开发调试 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  run)
    FLOW_ID="${2:?请提供流程ID}"
    BODY="${3:-{}}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/dev/flow/${FLOW_ID}"
    ;;
  *)
    echo "嘀嗒开发调试 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  run <flowId> [json]  立即运行流程（可传入参数JSON）"
    echo ""
    echo "示例:"
    echo "  bash api.sh run 123"
    echo "  bash api.sh run 123 '{\"param1\":\"value1\"}'"
    ;;
esac
