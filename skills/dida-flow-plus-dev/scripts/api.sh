#!/bin/bash
# 嘀嗒Plus流程开发调试 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  start)
    ID="${2:?请提供流程ID}"
    BODY="${3:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/plus/flow/route/dev/start/${ID}"
    ;;
  status)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/dev/status/${ID}"
    ;;
  stop)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/plus/flow/route/dev/stop/${ID}"
    ;;
  results)
    ID="${2:?请提供流程实例ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/dev/results/${ID}"
    ;;
  *)
    echo "嘀嗒Plus流程开发调试 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  start <id> [json]   启动调试（JSON可通过管道传入）"
    echo "  status <id>         查询调试状态"
    echo "  stop <id>           停止调试"
    echo "  results <id>        获取节点执行结果"
    ;;
esac
