# 自定义函数分组管理 - 数据模型参考

## CustomFunctionGroupDTO

自定义函数分组数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 分组ID |
| name | String | 分组名称 |
| description | String | 分组描述 |
| sort | Integer | 排序序号 |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |

### 请求示例 - 保存分组

```json
{
  "name": "数据转换函数",
  "description": "用于数据格式转换的自定义函数",
  "sort": 1
}
```

### 响应示例 - 成功

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "数据转换函数",
    "description": "用于数据格式转换的自定义函数",
    "sort": 1,
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 10:00:00"
  }
}
```

### 响应示例 - 列表

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "数据转换函数",
      "sort": 1
    },
    {
      "id": 2,
      "name": "业务逻辑函数",
      "sort": 2
    }
  ]
}
```
