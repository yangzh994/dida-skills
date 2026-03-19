# 项目管理 - 数据模型参考

## ProjectDTO

项目数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 项目ID |
| name | String | 项目名称 |
| describe | String | 项目描述 |
| delete | int | 删除标识 |
| partnerId | Long | 企业ID |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |
| createId | String | 创建人ID |
| createName | String | 创建人名称 |
| updateId | String | 更新人ID |
| updateName | String | 更新人名称 |

### 请求示例

```json
{
  "name": "我的集成项目",
  "describe": "用于管理订单同步流程"
}
```

### 响应示例

```json
{
  "code": 200,
  "data": {
    "id": 1,
    "name": "我的集成项目",
    "describe": "用于管理订单同步流程",
    "delete": 0,
    "partnerId": 100,
    "createTime": "2026-01-15 10:30:00",
    "updateTime": "2026-01-15 10:30:00",
    "createId": "user001",
    "createName": "张三"
  }
}
```

## ResponseDto 通用响应结构

所有接口统一返回 `ResponseDto<T>` 格式：

```json
{
  "code": 200,
  "message": "success",
  "data": { ... }
}
```

错误响应：

```json
{
  "code": 500,
  "message": "错误信息",
  "data": null
}
```
