# 账户管理 - 数据模型参考

## AccountDTO

账户数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 账户ID |
| title | String | 账户名称 |
| config | String | 配置信息（JSON格式） |
| componentId | Long | 关联组件ID |
| projectId | Long | 关联项目ID |
| delete | int | 删除标识 |
| uri | String | URI |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |

### 请求示例 - 保存账户

```json
{
  "title": "MySQL生产环境",
  "config": "{\"host\":\"db.example.com\",\"port\":\"3306\",\"username\":\"admin\"}",
  "componentId": 10,
  "projectId": 1
}
```

## AccountExtendDTO

账户扩展信息（含表单定义）。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 账户ID |
| componentId | Long | 组件ID |
| projectId | Long | 项目ID |
| title | String | 账户名称 |
| define | String | 表单定义（JSON数组格式） |

### 响应示例 - 账户表单定义

```json
{
  "code": 200,
  "data": {
    "define": "[{\"name\":\"host\",\"type\":\"string\",\"label\":\"主机地址\"},{\"name\":\"port\",\"type\":\"number\",\"label\":\"端口\"}]"
  }
}
```

### 响应示例 - 账户编辑（带已填值）

```json
{
  "code": 200,
  "data": {
    "id": 5,
    "title": "MySQL生产环境",
    "define": "[{\"name\":\"host\",\"type\":\"string\",\"label\":\"主机地址\",\"value\":\"db.example.com\"},{\"name\":\"port\",\"type\":\"number\",\"label\":\"端口\",\"value\":\"3306\"}]"
  }
}
```
