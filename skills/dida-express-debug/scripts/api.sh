#!/bin/bash
# 嘀嗒表达式调试 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  valid)
    EXPR="${2:?请提供QL表达式}"
    curl -s "${HEADERS[@]}" -X POST -d "{\"express\":\"${EXPR}\"}" "${BASE_URL}/express/valid"
    ;;
  run)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/express/run"
    ;;
  *)
    echo "嘀嗒表达式调试 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  valid <expression>  校验QL表达式"
    echo "  run <json>          运行QL表达式"
    ;;
esac
