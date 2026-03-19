# 表达式调试 - 数据模型参考

## ExpressDTO

表达式数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| express | String | QL表达式内容 |
| variables | List\<Props\> | 变量列表 |
| payload | String | 载荷数据 |
| componentId | Long | 组件ID |

### 请求示例 - 校验表达式

```json
{
  "express": "a + b > 10"
}
```

### 请求示例 - 运行表达式

```json
{
  "express": "a + b",
  "variables": [
    {"name": "a", "value": "5", "type": "number"},
    {"name": "b", "value": "3", "type": "number"}
  ],
  "payload": "{}"
}
```

### 响应示例 - 运行结果

```json
{
  "code": 200,
  "data": 8
}
```
