# Plus流程开发调试 - 数据模型参考

## MessageDTO

调试消息数据传输对象，用于启动调试时传入测试数据。

| 字段 | 类型 | 说明 |
|------|------|------|
| body | String/Object | 消息体内容 |
| headers | Map | 请求头信息 |
| params | Map | 请求参数 |

### 请求示例 - 启动调试

```json
{
  "body": "{\"orderId\": 12345}",
  "headers": {
    "Content-Type": "application/json"
  },
  "params": {
    "env": "dev"
  }
}
```

## FlowNodeResult

流程节点执行结果对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| nodeId | String | 节点ID |
| nodeName | String | 节点名称 |
| status | String | 执行状态 (SUCCESS/FAIL/RUNNING) |
| input | Object | 节点输入数据 |
| output | Object | 节点输出数据 |
| error | String | 错误信息（失败时） |
| startTime | Long | 开始时间戳 |
| endTime | Long | 结束时间戳 |
| duration | Long | 执行耗时(ms) |

### 响应示例 - 节点结果列表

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
    },
    {
      "nodeId": "node_2",
      "nodeName": "数据转换",
      "status": "FAIL",
      "input": {"data": "..."},
      "error": "字段映射失败: target.name 不存在",
      "startTime": 1704067201000,
      "endTime": 1704067201500,
      "duration": 500
    }
  ]
}
```

### 响应示例 - 状态查询

```json
{
  "code": 200,
  "message": "success",
  "data": "RUNNING"
}
```

可能的状态值: `RUNNING`, `COMPLETED`, `FAILED`, `STOPPED`
