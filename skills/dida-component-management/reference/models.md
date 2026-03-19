# 组件管理 - 数据模型参考

## ComponentDTO

组件数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 组件ID |
| name | String | 组件名称 |
| code | String | 组件编码 |
| type | String | 组件类型 |
| group | String | 组件分组（trigger/action） |
| inputDefine | String | 组件配置定义（JSON格式） |
| authCode | String | 组件授权代码 |
| authCodeVerify | String | 授权验证代码 |
| icon | String | 组件图标URL |
| delete | int | 删除标识 |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |

### 请求示例 - 保存组件

```json
{
  "name": "HTTP请求",
  "code": "http_request",
  "type": "connector",
  "group": "action",
  "inputDefine": "[{\"name\":\"url\",\"type\":\"string\",\"label\":\"请求地址\"}]",
  "icon": "https://example.com/icon.png"
}
```

## ComponentGroupDTO

组件分组数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 分组ID |
| name | String | 分组名称 |
| code | String | 分组编码 |
| description | String | 分组描述 |
| componentIds | List\<Long\> | 组件ID列表 |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |

### 请求示例 - 保存组件分组

```json
{
  "name": "数据库连接器",
  "code": "db_connectors",
  "description": "数据库相关的连接器组件",
  "componentIds": [1, 2, 3]
}
```

### 响应示例 - 分组后的组件列表

```json
{
  "code": 200,
  "data": [
    {
      "id": 1,
      "name": "数据库连接器",
      "code": "db_connectors",
      "componentIds": [1, 2, 3]
    }
  ]
}
```
