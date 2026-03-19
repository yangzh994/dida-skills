# 日志管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| ES日志列表 | GET | /log/es/log/{flowId} | 分页查询ES日志 |
| ES日志详情 | GET | /log/es/log/detail?id= | 查询日志详情 |
| 触发器日志 | GET | /log/trigger/log/{flowId} | 分页查询触发器日志 |

---

## 1. 查询ES日志列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/log/es/log/1?runId=run001&status=SUCCESS&page=1&pageSize=20"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | path | Long | 是 | 流程ID |
| runId | query | String | 否 | 运行ID |
| traceId | query | String | 否 | 追踪ID |
| status | query | String | 否 | 状态筛选 |
| search | query | String | 否 | 全文搜索关键词 |
| startTime | query | String | 否 | 开始时间 |
| endTime | query | String | 否 | 结束时间 |
| page | query | Integer | 否 | 页码（默认1） |
| pageSize | query | Integer | 否 | 每页条数（默认20） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "total": 100,
    "page": 1,
    "pageSize": 20,
    "list": [
      {
        "id": "log_001",
        "flowId": 1,
        "runId": "run001",
        "traceId": "trace001",
        "status": "SUCCESS",
        "message": "流程执行成功",
        "createTime": "2025-01-01 10:00:00"
      }
    ]
  }
}
```

---

## 2. 查询ES日志详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/log/es/log/detail?id=log_001"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | query | String | 是 | 日志ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": "log_001",
    "flowId": 1,
    "runId": "run001",
    "traceId": "trace001",
    "status": "SUCCESS",
    "message": "流程执行成功",
    "input": "{...}",
    "output": "{...}",
    "createTime": "2025-01-01 10:00:00"
  }
}
```

---

## 3. 查询触发器日志

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/log/trigger/log/1?runId=run001&page=1&pageSize=20"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | path | Long | 是 | 流程ID |
| runId | query | String | 否 | 运行ID |
| page | query | Integer | 否 | 页码（默认1） |
| pageSize | query | Integer | 否 | 每页条数（默认20） |

---

## 调用流程

```
1. 查看流程执行日志 → GET /log/es/log/{flowId}
2. 按条件筛选（runId, traceId, status, 时间范围）
3. 查看详情 → GET /log/es/log/detail?id=
4. 查看触发器日志 → GET /log/trigger/log/{flowId}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
