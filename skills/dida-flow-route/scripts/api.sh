#!/bin/bash
# 嘀嗒流程路由查询 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get)
    FLOW_ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/flow/route/${FLOW_ID}"
    ;;
  *)
    echo "嘀嗒流程路由查询 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  get <flowId>   获取流程路由信息"
    ;;
esac
