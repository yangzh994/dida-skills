#!/bin/bash
# 嘀嗒灰度发布管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  # 灰度功能
  func-save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/gray/function"
    ;;
  func-get)
    ID="${2:?请提供ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/function/${ID}"
    ;;
  func-list)
    FUNCTION_ID="${2:?请提供功能ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/function/function/${FUNCTION_ID}"
    ;;
  func-base)
    FUNCTION_ID="${2:?请提供功能ID}"
    BASE_FLAG="${3:?请提供基版标志(true/false)}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/function/function/${FUNCTION_ID}/base/${BASE_FLAG}"
    ;;
  func-delete)
    ID="${2:?请提供ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/gray/function/${ID}"
    ;;
  func-selectable)
    TRAFFIC_ID="${2:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/function/selectable?trafficId=${TRAFFIC_ID}"
    ;;
  # 流量版本
  traffic-save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/gray/traffic"
    ;;
  traffic-get)
    ID="${2:?请提供ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/traffic/${ID}"
    ;;
  traffic-list)
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/traffic/list"
    ;;
  traffic-page)
    STATUS="${2:-}" KEYWORD="${3:-}" PAGE="${4:-1}" SIZE="${5:-10}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/traffic/page?status=${STATUS}&keyword=${KEYWORD}&page=${PAGE}&pageSize=${SIZE}"
    ;;
  traffic-effective)
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/traffic/effective"
    ;;
  traffic-delete)
    ID="${2:?请提供ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/gray/traffic/${ID}"
    ;;
  traffic-switch)
    ID="${2:?请提供流量配置ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/gray/traffic/${ID}/switch-base"
    ;;
  traffic-logs)
    ID="${2:?请提供流量配置ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/gray/traffic/${ID}/logs"
    ;;
  *)
    echo "嘀嗒灰度发布管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "灰度功能:"
    echo "  func-save <json>                    保存灰度功能"
    echo "  func-get <id>                       获取灰度功能"
    echo "  func-list <functionId>              按功能ID查询"
    echo "  func-base <functionId> <baseFlag>   按基版标志查询"
    echo "  func-delete <id>                    删除灰度功能"
    echo "  func-selectable [trafficId]         获取可选功能"
    echo ""
    echo "流量版本:"
    echo "  traffic-save <json>                 保存流量版本"
    echo "  traffic-get <id>                    获取流量版本"
    echo "  traffic-list                        获取所有版本"
    echo "  traffic-page [status] [keyword] [page] [size]  分页查询"
    echo "  traffic-effective                   获取生效版本"
    echo "  traffic-delete <id>                 删除版本"
    echo "  traffic-switch <id>                 切换到基版"
    echo "  traffic-logs <id>                   获取操作日志"
    ;;
esac
