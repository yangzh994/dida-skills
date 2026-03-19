#!/bin/bash
# 嘀嗒流量标签 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get-partner)
    curl -s "${HEADERS[@]}" "${BASE_URL}/traffic/tag/get/partner"
    ;;
  *)
    echo "嘀嗒流量标签 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  get-partner    获取合作伙伴ID（根据请求信息识别）"
    ;;
esac
