# Plus流程开发调试 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 启动调试 | POST | /plus/flow/route/dev/start/{id} | 启动Plus流程调试 |
| 查询状态 | GET | /plus/flow/route/dev/status/{id} | 查询调试状态 |
| 停止调试 | POST | /plus/flow/route/dev/stop/{id} | 停止调试 |
| 节点结果 | GET | /plus/flow/route/dev/results/{id} | 获取节点执行结果 |

---

## 1. 启动调试

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "body": "{\"orderId\": 12345}",
    "headers": {"Content-Type": "application/json"},
    "params": {"env": "dev"}
  }' \
  "http://localhost:8080/plus/flow/route/dev/start/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | path | Long | 是 | 流程ID |
| body | body.body | String/Object | 否 | 消息体 |
| headers | body.headers | Map | 否 | 请求头 |
| params | body.params | Map | 否 | 请求参数 |

### 成功响应

```json
{"code": 200, "message": "success", "data": null}
```

---

## 2. 查询调试状态

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/plus/flow/route/dev/status/1"
```

### 成功响应

```json
{"code": 200, "message": "success", "data": "RUNNING"}
```

### 可能的状态值

| 状态 | 说明 |
|------|------|
| RUNNING | 运行中 |
| COMPLETED | 已完成 |
| FAILED | 执行失败 |
| STOPPED | 已停止 |

---

## 3. 停止调试

通过Redis发布停止事件，异步停止流程。

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/plus/flow/route/dev/stop/1"
```

---

## 4. 获取节点执行结果

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/plus/flow/route/dev/results/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "nodeId": "node_1",
      "nodeName": "HTTP请求",
      "status": "SUCCESS",
      "input": {"url": "https://api.example.com/orders"},
      "output": {"statusCode": 200, "body": "..."},
      "startTime": 1704067200000,
      "endTime": 1704067201000,
      "duration": 1000
    }
  ]
}
```

---

## 调用流程

```
1. 创建Plus流程 → POST /plus/flow/route
2. 启动调试 → POST /plus/flow/route/dev/start/{id}
3. 轮询状态 → GET /plus/flow/route/dev/status/{id}
4. 查看结果 → GET /plus/flow/route/dev/results/{id}
5. 如需停止 → POST /plus/flow/route/dev/stop/{id}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
