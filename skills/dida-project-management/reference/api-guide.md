# 项目管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 获取项目 | GET | /project/{id} | 根据ID获取项目详情 |
| 保存项目 | POST | /project | 创建或更新项目 |
| 删除项目 | DELETE | /project/{id} | 删除指定项目 |
| 获取全部项目 | GET | /project?name= | 按名称搜索项目列表 |

---

## 1. 获取项目详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/project/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | path | Long | 是 | 项目ID |

### 成功响应 (200)

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "订单集成项目",
    "description": "订单系统与ERP的数据同步",
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 10:00:00",
    "createId": "user001",
    "createName": "张三"
  }
}
```

### 错误响应

```json
{
  "code": 500,
  "message": "项目不存在",
  "data": null
}
```

---

## 2. 保存项目

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"name":"订单集成项目","description":"订单系统与ERP的数据同步"}' \
  "http://localhost:8080/project"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | body | String | 是 | 项目名称 |
| description | body | String | 否 | 项目描述 |
| id | body | Long | 否 | 项目ID（传入则更新，不传则创建） |

### 成功响应 (200)

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "订单集成项目",
    "description": "订单系统与ERP的数据同步",
    "createTime": "2025-01-01 10:00:00",
    "updateTime": "2025-01-01 10:00:00"
  }
}
```

### 参数校验规则

- `name`: 不能为空，建议长度不超过100字符
- 如果传入 `id`，则为更新操作；不传 `id` 则为新建操作

---

## 3. 删除项目

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X DELETE \
  "http://localhost:8080/project/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | path | Long | 是 | 项目ID |

### 成功响应 (200)

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "订单集成项目"
  }
}
```

### 注意事项

- 删除项目前请确保项目下没有正在运行的流程
- 删除操作不可逆

---

## 4. 获取全部项目

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/project?name=订单"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | query | String | 是 | 项目名称（支持模糊搜索） |

### 成功响应 (200)

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "订单集成项目",
      "description": "订单系统与ERP的数据同步"
    },
    {
      "id": 2,
      "name": "订单通知项目",
      "description": "订单状态变更通知"
    }
  ]
}
```

---

## 调用流程

```
1. 创建项目 (POST /project)
   ↓
2. 在项目下创建流程 (POST /flow, projectId=项目ID)
   ↓
3. 查看项目详情 (GET /project/{id})
   ↓
4. 不再需要时删除项目 (DELETE /project/{id})
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
| 401 | 未授权（Token无效或过期） |
