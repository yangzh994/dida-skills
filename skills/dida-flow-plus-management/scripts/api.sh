#!/bin/bash
# 嘀嗒增强流程管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/${ID}"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/plus/flow/route"
    ;;
  delete)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/plus/flow/route/${ID}"
    ;;
  copy)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/plus/flow/route/copy/${ID}"
    ;;
  list)
    NAME="${2:-}" STATUS="${3:-}" PAGE="${4:-1}" SIZE="${5:-10}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/list?name=${NAME}&status=${STATUS}&page=${PAGE}&pageSize=${SIZE}"
    ;;
  list-type)
    TYPE="${2:?请提供类型(0=有触发器,1=无触发器)}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/list/type/${TYPE}"
    ;;
  list-all)
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/list/all"
    ;;
  deploy)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/plus/flow/route/deploy/${ID}"
    ;;
  undeploy)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/plus/flow/route/unDeploy/${ID}"
    ;;
  export)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -o "flow_plus_${ID}.json" "${BASE_URL}/plus/flow/route/export/${ID}"
    echo "已导出到 flow_plus_${ID}.json"
    ;;
  import)
    FILE="${2:?请提供JSON文件路径}"
    curl -s -H "Authorization: Bearer $TOKEN" -F "file=@${FILE}" "${BASE_URL}/plus/flow/route/import"
    ;;
  dev-start)
    ID="${2:?请提供流程ID}"
    BODY="${3:-{}}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/plus/flow/route/dev/start/${ID}"
    ;;
  dev-status)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/dev/status/${ID}"
    ;;
  dev-stop)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/plus/flow/route/dev/stop/${ID}"
    ;;
  dev-results)
    ID="${2:?请提供流程实例ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/plus/flow/route/dev/results/${ID}"
    ;;
  *)
    echo "嘀嗒增强流程管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  get <id>              获取流程详情"
    echo "  save <json>           保存流程"
    echo "  delete <id>           删除流程"
    echo "  copy <id>             复制流程"
    echo "  list [name] [status] [page] [size]  分页查询"
    echo "  list-type <type>      按类型查询"
    echo "  list-all              查询全部"
    echo "  deploy <id>           部署流程"
    echo "  undeploy <id>         取消部署"
    echo "  export <id>           导出流程"
    echo "  import <file>         导入流程"
    echo "  dev-start <id> [json] 启动调试"
    echo "  dev-status <id>       查询运行状态"
    echo "  dev-stop <id>         停止运行"
    echo "  dev-results <id>      获取节点结果"
    ;;
esac
