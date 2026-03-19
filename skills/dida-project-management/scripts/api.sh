#!/bin/bash
# 嘀嗒项目管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  list)
    # 获取全部项目，可选名称搜索
    NAME="${2:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/project?name=${NAME}"
    ;;
  get)
    # 获取项目详情
    ID="${2:?请提供项目ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/project/${ID}"
    ;;
  save)
    # 保存项目 (JSON从stdin或第二个参数)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/project"
    ;;
  delete)
    # 删除项目
    ID="${2:?请提供项目ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/project/${ID}"
    ;;
  *)
    echo "嘀嗒项目管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  list [name]     获取全部项目（可选名称搜索）"
    echo "  get <id>        获取项目详情"
    echo "  save <json>     保存项目"
    echo "  delete <id>     删除项目"
    echo ""
    echo "环境变量:"
    echo "  DIDA_BASE_URL   服务地址 (默认: http://localhost:8080)"
    echo "  DIDA_TOKEN      认证Token"
    ;;
esac
