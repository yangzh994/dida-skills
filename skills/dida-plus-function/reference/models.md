# Plus函数管理 - 数据模型参考

## PlusFunctionOutputRefreshDTO

Plus函数输出刷新请求对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| functionId | Long | 函数ID |
| flowId | Long | 流程ID |
| nodeId | String | 节点ID |

### 请求示例

```json
{
  "functionId": 1,
  "flowId": 10,
  "nodeId": "node_1"
}
```

## RefreshFunctionOutputDTO

函数输出刷新响应对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| output | Object | 函数输出数据 |
| outputSchema | Object | 输出数据结构定义 |

### 响应示例

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "output": {
      "result": "处理完成",
      "count": 10
    },
    "outputSchema": {
      "type": "object",
      "properties": {
        "result": {"type": "string"},
        "count": {"type": "integer"}
      }
    }
  }
}
```

## ForeachIterationDTO

Foreach迭代输出请求对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| functionId | Long | 函数ID |
| flowId | Long | 流程ID |
| iterationIndex | Integer | 迭代索引 |
| nodeId | String | 节点ID |

### 请求示例

```json
{
  "functionId": 1,
  "flowId": 10,
  "iterationIndex": 0,
  "nodeId": "foreach_node_1"
}
```
