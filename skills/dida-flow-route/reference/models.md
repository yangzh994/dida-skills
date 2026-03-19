# 流程路由查询 - 数据模型参考

## FlowHttpRouteDTO

流程HTTP路由数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 路由ID |
| flowId | Long | 流程ID |
| uri | String | 路由URI |
| method | String | HTTP方法 |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |

### 响应示例 - 成功

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "flowId": 10,
    "uri": "/api/v1/orders/sync",
    "method": "POST",
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 10:00:00"
  }
}
```

### 响应示例 - 流程无路由

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```
