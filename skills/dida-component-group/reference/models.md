# 组件分组管理 - 数据模型参考

## ComponentGroupDTO

组件分组数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 分组ID |
| name | String | 分组名称 |
| description | String | 分组描述 |
| sort | Integer | 排序序号 |
| components | List | 分组下的组件列表（聚合查询时返回） |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |

### 请求示例 - 保存分组

```json
{
  "name": "HTTP组件",
  "description": "HTTP相关的连接器组件",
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
    "name": "HTTP组件",
    "description": "HTTP相关的连接器组件",
    "sort": 1,
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 10:00:00"
  }
}
```

### 响应示例 - 分组聚合

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "HTTP组件",
      "components": [
        { "id": 10, "name": "HTTP请求" },
        { "id": 11, "name": "HTTP监听" }
      ]
    }
  ]
}
```
