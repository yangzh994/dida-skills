#!/bin/bash
# 嘀嗒指标报表 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  report)
    curl -s "${HEADERS[@]}" "${BASE_URL}/metric/report"
    ;;
  *)
    echo "嘀嗒指标报表 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  report    获取Quick BI报表页面信息"
    ;;
esac
