#!/bin/bash
# 嘀嗒合作伙伴信息 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  all)
    NAME="${2:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/partner/info/all?name=${NAME}"
    ;;
  *)
    echo "嘀嗒合作伙伴信息 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  all [name]    获取所有合作伙伴信息（可选名称搜索）"
    ;;
esac
