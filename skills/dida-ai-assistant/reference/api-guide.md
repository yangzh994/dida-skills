# AI助手 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 生成QL表达式 | POST | /ai/generate | AI生成QLExpress表达式 |
| AI聊天(GET) | GET | /ai/chat/stream | SSE流式聊天（GET方式） |
| AI聊天(POST) | POST | /ai/chat/stream | SSE流式聊天（POST方式） |

---

## 1. 生成QL表达式

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"content": "将订单金额乘以0.9并四舍五入"}' \
  "http://localhost:8080/ai/generate"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| content | body | String | 是 | 自然语言描述 |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": "Math.round(amount * 0.9 * 100) / 100.0"
}
```

---

## 2. AI聊天流式接口 (GET)

返回 Server-Sent Events (SSE) 流。

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -N \
  "http://localhost:8080/ai/chat/stream?flowId=1&question=这个流程怎么优化"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | query | Long | 否 | 流程ID（可选，提供上下文） |
| question | query | String | 是 | 聊天问题 |

### SSE事件格式

```
event: message
data: 这个流程可以

event: message
data: 通过以下方式优化

event: done
data: [DONE]
```

### SSE事件类型

| 事件名 | 说明 |
|--------|------|
| message | 消息增量内容 |
| done | 聊天完成信号，data为`[DONE]` |
| error | 错误信息 |

---

## 3. AI聊天流式接口 (POST)

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -N \
  -X POST \
  -d '{"flowId": 1, "question": "这个流程怎么优化"}' \
  "http://localhost:8080/ai/chat/stream"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | body | Long | 否 | 流程ID |
| question | body | String | 是 | 聊天问题 |

---

## 注意事项

- SSE连接超时时间为30秒
- 使用Coze Agent作为AI后端
- 流式响应需要客户端支持SSE（EventSource）
- 错误时会发送 `error` 事件后关闭连接

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | AI服务异常 |
