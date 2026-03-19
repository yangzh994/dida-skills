#!/bin/bash
# 嘀嗒系统监控 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  pool-info)
    curl -s "${HEADERS[@]}" "${BASE_URL}/fork/pool/info"
    ;;
  *)
    echo "嘀嗒系统监控 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  pool-info    查看ForkJoinPool线程池信息"
    ;;
esac
