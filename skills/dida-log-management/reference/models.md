# 日志管理 - 数据模型参考

## LogDTO

ES日志数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 日志ID |
| componentName | String | 组件名称 |
| functionName | String | 函数名称 |
| runId | String | 运行ID |
| flowId | Long | 流程ID |
| traceId | String | 追踪ID |
| status | String | 执行状态 |
| runTime | Date | 运行时间 (yyyy-MM-dd HH:mm:ss) |
| timeStrap | Long | 时间戳 |
| content | String | 日志内容 |

### 响应示例

```json
{
  "code": 200,
  "data": {
    "page": 1,
    "pageSize": 20,
    "total": 150,
    "list": [
      {
        "id": "log_001",
        "componentName": "HTTP请求",
        "functionName": "查询订单",
        "runId": "run_abc123",
        "flowId": 10,
        "traceId": "trace_xyz",
        "status": "SUCCESS",
        "runTime": "2026-03-19 10:30:00",
        "content": "{\"request\":{},\"response\":{}}"
      }
    ]
  }
}
```

## TriggerLogDTO

触发器日志数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 日志ID |
| runId | String | 运行ID |
| flowId | Long | 流程ID |
| startTime | Date | 开始时间 (yyyy-MM-dd HH:mm:ss) |
| endTime | Date | 结束时间 (yyyy-MM-dd HH:mm:ss) |

## PageDTO\<T\>

通用分页对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| page | Integer | 当前页码 |
| pageSize | Integer | 每页条数 |
| total | Long | 总记录数 |
| list | List\<T\> | 数据列表 |
