# AI辅助 - 数据模型参考

## QLExpressGenerateDTO

QL表达式生成请求。

| 字段 | 类型 | 说明 |
|------|------|------|
| content | String | 自然语言描述 |

### 请求示例

```json
{
  "content": "判断订单金额大于100并且状态为已支付"
}
```

### 响应示例

```json
{
  "code": 200,
  "data": "order.amount > 100 && order.status == '已支付'"
}
```

## AiChatRequestDTO

AI聊天请求（POST方式）。

| 字段 | 类型 | 说明 |
|------|------|------|
| flowId | Long | 流程ID（可选，提供上下文） |
| question | String | 聊天问题 |

### 请求示例

```json
{
  "flowId": 10,
  "question": "这个流程的触发条件是什么？"
}
```

## SSE 流式响应格式

AI聊天接口返回 Server-Sent Events 流：

```
event: message
data: 这是AI

event: message
data: 的回复内容

event: done
data: [DONE]
```

错误时：

```
event: error
data: AI服务异常，请稍后重试
```
