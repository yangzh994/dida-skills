# 表达式调试 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 校验表达式 | POST | /express/valid | 校验QLExpress表达式是否合法 |
| 运行表达式 | POST | /express/run | 执行QLExpress表达式并返回结果 |

---

## 1. 校验表达式

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"express": "a + b * 2"}' \
  "http://localhost:8080/express/valid"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| express | body | String | 是 | QLExpress表达式 |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": true
}
```

### 说明

当前实现始终返回 `true`（校验逻辑已注释）。

---

## 2. 运行表达式

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "express": "a + b * 2",
    "context": {"a": 10, "b": 5}
  }' \
  "http://localhost:8080/express/run"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| express | body | String | 是 | QLExpress表达式 |
| context | body | Object | 否 | 表达式上下文变量 |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": 20
}
```

---

## 调用流程

```
1. 编写表达式
2. 校验语法 → POST /express/valid
3. 运行测试 → POST /express/run（传入测试上下文）
4. 确认结果后在流程中使用
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 表达式执行错误 |
