# 事件触发 - 数据模型参考

## StartEventDTO

启动事件数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| flowId | Long | 流程ID |
| payload | String | 事件载荷（JSON格式） |

### 请求示例

```json
{
  "flowId": 10,
  "payload": "{\"orderId\":\"12345\",\"event\":\"order_created\"}"
}
```

## 说明

- 该接口为异步触发，无返回值
- 用于外部系统通过事件机制触发流程执行
- payload 内容由具体流程的触发器定义决定
