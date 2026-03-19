# 流程管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询流程 | GET | /flow/{id} | 根据ID获取流程 |
| 项目流程列表 | GET | /flow/project/{id} | 获取项目下所有流程 |
| 按名称搜索 | GET | /flow/project/{id}/{name} | 按项目ID和名称搜索 |
| 保存流程 | POST | /flow | 创建或更新流程 |
| 保存元信息 | POST | /flow/meta | 保存流程元数据 |
| 删除流程 | DELETE | /flow/{id} | 删除流程 |
| 模板创建 | POST | /flow/template/create | 根据模板创建流程 |
| 拷贝流程 | POST | /flow/copy | 拷贝流程到项目 |
| 导出流程 | GET | /flow/export/{id} | 导出为JSON文件 |
| 导入流程 | POST | /flow/import | 从JSON文件导入 |
| 部署流程 | POST | /flow/deploy/{flowId} | 部署流程 |
| 停止流程 | POST | /flow/undeploy/{flowId} | 停止流程 |
| 路由查询 | GET | /flow/route/{flowId} | 获取路由信息 |

---

## 1. 查询流程详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/flow/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | path | Long | 是 | 流程ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "订单同步流程",
    "projectId": 1,
    "meta": "{\"nodes\":[...],\"edges\":[...]}",
    "viewMeta": "...",
    "status": 1,
    "version": "1.0",
    "uri": "/api/v1/order-sync",
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 12:00:00",
    "createId": "user001",
    "createName": "张三"
  }
}
```

---

## 2. 获取项目下的流程列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/flow/project/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {"id": 1, "name": "订单同步流程", "status": 1},
    {"id": 2, "name": "库存更新流程", "status": 0}
  ]
}
```

---

## 3. 按名称搜索流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/flow/project/1/订单"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | path | Long | 是 | 项目ID |
| name | path | String | 是 | 流程名称（模糊匹配） |

---

## 4. 保存流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "name": "订单同步流程",
    "projectId": 1,
    "meta": "{\"nodes\":[],\"edges\":[]}",
    "status": 0
  }' \
  "http://localhost:8080/flow"
```

### 参数校验规则

- `name`: 必填，流程名称
- `projectId`: 必填，所属项目ID
- `meta`: JSON格式的流程定义（节点和边）
- `status`: 0=未发布, 1=已发布

---

## 5. 保存流程元信息

仅更新流程的 meta 字段（流程画布数据），不影响其他字段。

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"id": 1, "meta": "{\"nodes\":[...],\"edges\":[...]}"}' \
  "http://localhost:8080/flow/meta"
```

---

## 6. 删除流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X DELETE \
  "http://localhost:8080/flow/1"
```

### 注意事项

- 删除前请先停止流程（undeploy）
- 删除操作为逻辑删除（设置delete标识）

---

## 7. 模板创建流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "projectId": 1,
    "sourceFunctionId": 100,
    "targetFunctionId": [200, 201]
  }' \
  "http://localhost:8080/flow/template/create"
```

---

## 8. 拷贝流程到项目

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"flowId": 10, "projectId": 2}' \
  "http://localhost:8080/flow/copy"
```

### 参数校验

- `flowId`: 必填（@Validated）
- `projectId`: 必填（@Validated）

---

## 9. 导出流程

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -o "flow_1.json" \
  "http://localhost:8080/flow/export/1"
```

### 响应

返回JSON文件下载（Content-Disposition: attachment），文件格式：

```json
{
  "type": "dida",
  "data": { "id": 1, "name": "...", "meta": "..." }
}
```

---

## 10. 导入流程

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -F "file=@flow_1.json" \
  -F "projectId=1" \
  "http://localhost:8080/flow/import"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| file | form | MultipartFile | 是 | JSON文件 |
| projectId | form | Long | 是 | 目标项目ID |

### 错误响应

```json
{"code": 500, "message": "文件为空，请上传有效的文件!", "data": null}
{"code": 500, "message": "导入类型不是嘀嗒流程!", "data": null}
{"code": 500, "message": "导入文件失败!", "data": null}
```

### 注意事项

- 文件 `type` 字段必须为 `dida`
- 导入后流程状态重置为未发布
- 导入后会生成新的URI

---

## 11. 部署/停止流程

### 部署

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/flow/deploy/1"
```

### 停止

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/flow/undeploy/1"
```

---

## 调用流程

```
1. 创建项目 → POST /project
2. 创建流程 → POST /flow (projectId=项目ID)
3. 编辑流程画布 → POST /flow/meta
4. 部署流程 → POST /flow/deploy/{flowId}
5. 查看路由 → GET /flow/route/{flowId}
6. 停止流程 → POST /flow/undeploy/{flowId}
7. 导出备份 → GET /flow/export/{id}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 404 | 流程不存在（导出时） |
| 500 | 服务器内部错误 |
