#!/bin/bash
# 嘀嗒AI辅助 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  generate)
    CONTENT="${2:?请提供自然语言描述}"
    curl -s "${HEADERS[@]}" -X POST -d "{\"content\":\"${CONTENT}\"}" "${BASE_URL}/ai/generate"
    ;;
  chat)
    QUESTION="${2:?请提供问题}"
    FLOW_ID="${3:-}"
    curl -s -N "${HEADERS[@]}" "${BASE_URL}/ai/chat/stream?question=${QUESTION}&flowId=${FLOW_ID}"
    ;;
  chat-post)
    BODY="${2:-$(cat)}"
    curl -s -N "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/ai/chat/stream"
    ;;
  *)
    echo "嘀嗒AI辅助 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  generate <描述>           AI生成QL表达式"
    echo "  chat <问题> [flowId]      AI聊天(GET SSE流)"
    echo "  chat-post <json>          AI聊天(POST SSE流)"
    ;;
esac
