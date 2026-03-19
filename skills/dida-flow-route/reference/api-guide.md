# 流程路由查询 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 获取路由信息 | GET | /flow/route/{flowId} | 根据流程ID获取HTTP路由 |

---

## 1. 获取路由信息

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/flow/route/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | path | Long | 是 | 流程ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "flowId": 1,
    "uri": "/api/v1/orders/sync",
    "method": "POST",
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 10:00:00"
  }
}
```

### 无路由响应

```json
{"code": 200, "message": "success", "data": null}
```

---

## 说明

- 只有包含HTTP触发器的流程才会有路由信息
- 路由URI是流程对外暴露的HTTP访问地址
- 部署流程后自动生成路由

## 调用流程

```
1. 部署流程 → POST /flow/deploy/{flowId}
2. 查询路由 → GET /flow/route/{flowId}
3. 使用路由URI调用流程
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
