# 启动事件 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 触发启动事件 | * | /event/start | 触发流程启动事件 |

---

## 1. 触发启动事件

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "flowId": 1,
    "payload": {"orderId": 12345, "action": "create"}
  }' \
  "http://localhost:8080/event/start"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | body | Long | 是 | 要启动的流程ID |
| payload | body | Object | 是 | 事件负载数据 |

### 说明

- 此接口无返回值（void）
- 使用 `@RequestMapping` 支持所有HTTP方法
- 触发后流程异步执行
- 通过 FlowStartupService 启动指定流程

---

## 调用流程

```
1. 确保流程已部署 → POST /flow/deploy/{flowId}
2. 触发启动事件 → POST /event/start
3. 查看执行日志 → GET /log/es/log/{flowId}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功（无返回体） |
| 500 | 服务器内部错误 |
