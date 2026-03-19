#!/bin/bash
# 嘀嗒日志管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  es-log)
    FLOW_ID="${2:?请提供流程ID}"
    PAGE="${3:-1}" SIZE="${4:-20}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/log/es/log/${FLOW_ID}?page=${PAGE}&pageSize=${SIZE}"
    ;;
  es-log-filter)
    FLOW_ID="${2:?请提供流程ID}"
    RUN_ID="${3:-}" TRACE_ID="${4:-}" STATUS="${5:-}" START="${6:-}" END="${7:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/log/es/log/${FLOW_ID}?runId=${RUN_ID}&traceId=${TRACE_ID}&status=${STATUS}&startTime=${START}&endTime=${END}"
    ;;
  es-detail)
    ID="${2:?请提供日志ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/log/es/log/detail?id=${ID}"
    ;;
  trigger-log)
    FLOW_ID="${2:?请提供流程ID}"
    PAGE="${3:-1}" SIZE="${4:-20}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/log/trigger/log/${FLOW_ID}?page=${PAGE}&pageSize=${SIZE}"
    ;;
  *)
    echo "嘀嗒日志管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  es-log <flowId> [page] [size]                    查询ES日志"
    echo "  es-log-filter <flowId> [runId] [traceId] [status] [start] [end]  带条件查询"
    echo "  es-detail <id>                                    查询日志详情"
    echo "  trigger-log <flowId> [page] [size]               查询触发器日志"
    ;;
esac
