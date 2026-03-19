#!/bin/bash
# 嘀嗒K8s资源管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  pods)
    PREFIX="${2:-}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/k8s/pods?prefix=${PREFIX}"
    ;;
  configmap)
    NAME="${2:?请提供ConfigMap名称(必须以dida-runtime开头)}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/k8s/configmaps/${NAME}"
    ;;
  *)
    echo "嘀嗒K8s资源管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  pods [prefix]        查询Pod列表（可选前缀过滤）"
    echo "  configmap <name>     更新ConfigMap（名称须以dida-runtime开头）"
    ;;
esac
