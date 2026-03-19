# Plus流程管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 保存流程 | POST | /plus/flow/route | 创建或更新Plus流程 |
| 删除流程 | DELETE | /plus/flow/route/{id} | 删除Plus流程 |
| 获取流程 | GET | /plus/flow/route/{id} | 获取流程详情 |
| 部署流程 | POST | /plus/flow/route/deploy/{id} | 部署Plus流程 |
| 取消部署 | POST | /plus/flow/route/unDeploy/{id} | 取消部署 |
| 复制流程 | POST | /plus/flow/route/copy/{id} | 复制流程 |
| 分页查询 | GET | /plus/flow/route/list | 分页查询流程列表 |
| 按类型查询 | GET | /plus/flow/route/list/type/{type} | 按类型查询 |
| 全部列表 | GET | /plus/flow/route/list/all | 获取全部流程 |
| 导出流程 | GET | /plus/flow/route/export/{id} | 导出为JSON |
| 导入流程 | POST | /plus/flow/route/import | 从JSON导入 |

---

## 1. 保存Plus流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "name": "订单处理Plus流程",
    "meta": "{\"nodes\":[],\"edges\":[]}",
    "type": 0
  }' \
  "http://localhost:8080/plus/flow/route"
```

---

## 2. 获取流程详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/plus/flow/route/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "订单处理Plus流程",
    "meta": "{\"nodes\":[...],\"edges\":[...]}",
    "status": 1,
    "type": 0,
    "createTime": "2025-01-01 10:00:00"
  }
}
```

---

## 3. 部署/取消部署

### 部署

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/plus/flow/route/deploy/1"
```

### 取消部署

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/plus/flow/route/unDeploy/1"
```

---

## 4. 复制流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/plus/flow/route/copy/1"
```

---

## 5. 分页查询流程列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/plus/flow/route/list?name=订单&status=1&page=1&pageSize=10"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | query | String | 否 | 流程名称（模糊搜索） |
| status | query | Integer | 否 | 状态筛选 |
| page | query | Integer | 否 | 页码（默认1） |
| pageSize | query | Integer | 否 | 每页条数（默认10） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "total": 50,
    "page": 1,
    "pageSize": 10,
    "list": [
      {"id": 1, "name": "订单处理Plus流程", "status": 1}
    ]
  }
}
```

---

## 6. 按类型查询

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/plus/flow/route/list/type/0"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| type | path | Integer | 是 | 流程类型：0=有触发器，1=无触发器 |

---

## 7. 导出流程

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -o "plus_1.json" \
  "http://localhost:8080/plus/flow/route/export/1"
```

### 导出文件格式

```json
{
  "type": "plus",
  "data": { "id": 1, "name": "...", "meta": "..." }
}
```

---

## 8. 导入流程

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -F "file=@plus_1.json" \
  "http://localhost:8080/plus/flow/route/import"
```

### 错误响应

```json
{"code": 500, "message": "文件为空，请上传有效的文件!", "data": null}
{"code": 500, "message": "导入类型不是嘀嗒plus流程!", "data": null}
```

---

## 调用流程

```
1. 创建Plus流程 → POST /plus/flow/route
2. 编辑流程画布
3. 部署流程 → POST /plus/flow/route/deploy/{id}
4. 调试流程 → POST /plus/flow/route/dev/start/{id}（见dida-flow-plus-dev）
5. 取消部署 → POST /plus/flow/route/unDeploy/{id}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 404 | 流程不存在（导出时） |
| 500 | 服务器内部错误 |
