#!/bin/bash
# 嘀嗒流程部署管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  deploy)
    FLOW_ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/flow/deploy/${FLOW_ID}"
    ;;
  undeploy)
    FLOW_ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/flow/undeploy/${FLOW_ID}"
    ;;
  *)
    echo "嘀嗒流程部署管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  deploy <flowId>     部署流程"
    echo "  undeploy <flowId>   停止流程"
    ;;
esac
