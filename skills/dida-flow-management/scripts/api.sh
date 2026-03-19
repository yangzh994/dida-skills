#!/bin/bash
# 嘀嗒流程管理 API 调用脚本
# 用法: bash api.sh <action> [params...]

BASE_URL="${DIDA_BASE_URL:-http://localhost:8080}"
TOKEN="${DIDA_TOKEN:-}"
HEADERS=(-H "Content-Type: application/json")
[ -n "$TOKEN" ] && HEADERS+=(-H "Authorization: Bearer $TOKEN")

action="${1:-help}"

case "$action" in
  get)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/flow/${ID}"
    ;;
  list)
    PROJECT_ID="${2:?请提供项目ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/flow/project/${PROJECT_ID}"
    ;;
  search)
    PROJECT_ID="${2:?请提供项目ID}"
    NAME="${3:?请提供流程名称}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/flow/project/${PROJECT_ID}/${NAME}"
    ;;
  save)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/flow"
    ;;
  save-meta)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/flow/meta"
    ;;
  delete)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X DELETE "${BASE_URL}/flow/${ID}"
    ;;
  deploy)
    FLOW_ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/flow/deploy/${FLOW_ID}"
    ;;
  undeploy)
    FLOW_ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -X POST "${BASE_URL}/flow/undeploy/${FLOW_ID}"
    ;;
  export)
    ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" -o "flow_${ID}.json" "${BASE_URL}/flow/export/${ID}"
    echo "已导出到 flow_${ID}.json"
    ;;
  import)
    FILE="${2:?请提供JSON文件路径}"
    PROJECT_ID="${3:?请提供目标项目ID}"
    curl -s -H "Authorization: Bearer $TOKEN" -F "file=@${FILE}" -F "projectId=${PROJECT_ID}" "${BASE_URL}/flow/import"
    ;;
  template)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/flow/template/create"
    ;;
  copy)
    BODY="${2:-$(cat)}"
    curl -s "${HEADERS[@]}" -X POST -d "$BODY" "${BASE_URL}/flow/copy"
    ;;
  route)
    FLOW_ID="${2:?请提供流程ID}"
    curl -s "${HEADERS[@]}" "${BASE_URL}/flow/route/${FLOW_ID}"
    ;;
  *)
    echo "嘀嗒流程管理 API"
    echo "用法: bash api.sh <action> [params...]"
    echo ""
    echo "Actions:"
    echo "  get <id>                    获取流程详情"
    echo "  list <projectId>            获取项目下的流程列表"
    echo "  search <projectId> <name>   按名称搜索流程"
    echo "  save <json>                 保存流程"
    echo "  save-meta <json>            保存流程元信息"
    echo "  delete <id>                 删除流程"
    echo "  deploy <flowId>             部署流程"
    echo "  undeploy <flowId>           停止流程"
    echo "  export <id>                 导出流程为JSON"
    echo "  import <file> <projectId>   导入流程"
    echo "  template <json>             根据模板创建流程"
    echo "  copy <json>                 拷贝流程到项目"
    echo "  route <flowId>              获取路由信息"
    ;;
esac
