#!/bin/bash
# 嘀嗒Plus函数管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  refresh)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/plus/function/refreshOutput"
    ;;
  env-config)
    ID="${2:?请提供环境ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/plus/function/env/config/${ID}"
    ;;
  foreach)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/plus/function/foreach/iteration/output"
    ;;
  *)
    echo "嘀嗒Plus函数管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  refresh [json]      刷新函数输出（JSON可通过管道传入）"
    echo "  env-config <id>     更新环境配置"
    echo "  foreach [json]      Foreach迭代输出（JSON可通过管道传入）"
    ;;
esac
