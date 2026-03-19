# 自定义函数管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 保存函数 | POST | /custom/function/save | 创建或更新自定义函数 |
| 发布函数 | POST | /custom/function/publish/{id} | 发布自定义函数 |
| 取消发布 | POST | /custom/function/unPublish/{id} | 取消发布 |
| 删除函数 | DELETE | /custom/function/{id} | 删除自定义函数 |
| 获取详情 | GET | /custom/function/{id} | 获取函数详情 |
| 按分组查询 | GET | /custom/function/list/group/{groupId} | 按分组查询函数列表 |
| 已发布列表 | GET | /custom/function/publish/list | 获取已发布函数列表 |

---

## 1. 保存自定义函数

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "name": "金额格式化",
    "groupId": 1,
    "code": "function format(amount) { return amount.toFixed(2); }",
    "type": "GROOVY",
    "description": "将金额格式化为两位小数"
  }' \
  "http://localhost:8080/custom/function/save"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "金额格式化",
    "groupId": 1,
    "status": 0,
    "createTime": "2025-01-01 10:00:00"
  }
}
```

---

## 2. 发布自定义函数

发布后函数可在流程中使用。

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/custom/function/publish/1"
```

---

## 3. 取消发布

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/custom/function/unPublish/1"
```

---

## 4. 删除自定义函数

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X DELETE \
  "http://localhost:8080/custom/function/1"
```

---

## 5. 获取函数详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/custom/function/1"
```

---

## 6. 按分组查询函数列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/custom/function/list/group/1"
```

---

## 7. 获取已发布函数列表

返回 `CustomFunctionVO` 列表，用于流程中选择自定义函数。

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/custom/function/publish/list"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {"id": 1, "name": "金额格式化", "type": "GROOVY"},
    {"id": 2, "name": "日期转换", "type": "QLEXPRESS"}
  ]
}
```

---

## 调用流程

```
1. 创建分组 → POST /custom/function/group/save
2. 创建函数 → POST /custom/function/save
3. 测试函数逻辑
4. 发布函数 → POST /custom/function/publish/{id}
5. 在流程中使用已发布函数
6. 需要下线时取消发布 → POST /custom/function/unPublish/{id}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
