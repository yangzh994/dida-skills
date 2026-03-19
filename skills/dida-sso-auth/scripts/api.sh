#!/bin/bash
# 嘀嗒SSO认证 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  info)
    curl -s "${HEADERS[@]}" "${BASE_URL}/monitor/sso/info"
    ;;
  user)
    curl -s "${HEADERS[@]}" "${BASE_URL}/monitor/sso/user"
    ;;
  *)
    echo "嘀嗒SSO认证 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  info    获取当前登录信息"
    echo "  user    获取用户信息（未登录返回401）"
    ;;
esac
