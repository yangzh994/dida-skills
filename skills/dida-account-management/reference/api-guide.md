# 账户管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 获取账号列表 | GET | /account/list/{projectId}/{componentId}?title= | 按项目和组件查询账号 |
| 保存账户 | POST | /account | 保存基础账户信息 |
| 保存扩展账户 | POST | /account/extend/save | 保存带表单定义的账户 |
| 账户表单定义 | GET | /account/{componentId} | 获取组件的账户表单定义 |
| 账户编辑 | GET | /account/{componentId}/{accountId} | 获取账户编辑信息（含表单值） |

---

## 1. 获取账号列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/account/list/1/10?title=MySQL"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| projectId | path | Long | 是 | 项目ID |
| componentId | path | Long | 是 | 组件ID |
| title | query | String | 是 | 账户标题（支持模糊搜索） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "title": "MySQL生产库",
      "componentId": 10,
      "config": "{\"host\":\"db.example.com\",\"port\":\"3306\"}"
    }
  ]
}
```

---

## 2. 保存账户

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "title": "MySQL生产库",
    "componentId": 10,
    "projectId": 1,
    "config": "{\"host\":\"db.example.com\",\"port\":\"3306\",\"username\":\"root\"}"
  }' \
  "http://localhost:8080/account"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| title | body | String | 是 | 账户标题 |
| componentId | body | Long | 是 | 关联组件ID |
| projectId | body | Long | 是 | 所属项目ID |
| config | body | String(JSON) | 是 | 账户配置（JSON字符串） |

---

## 3. 保存扩展账户

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "title": "MySQL生产库",
    "componentId": 10,
    "projectId": 1,
    "define": "[{\"name\":\"host\",\"value\":\"db.example.com\"},{\"name\":\"port\",\"value\":\"3306\"}]"
  }' \
  "http://localhost:8080/account/extend/save"
```

---

## 4. 获取账户表单定义

获取组件的输入定义（inputDefine），用于前端渲染账户配置表单。

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/account/10"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "define": "[{\"name\":\"host\",\"label\":\"主机地址\",\"type\":\"input\"},{\"name\":\"port\",\"label\":\"端口\",\"type\":\"input\"}]"
  }
}
```

---

## 5. 账户编辑（获取已填值的表单）

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/account/10/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| componentId | path | Long | 是 | 组件ID |
| accountId | path | Long | 是 | 账户ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "title": "MySQL生产库",
    "define": "[{\"name\":\"host\",\"label\":\"主机地址\",\"type\":\"input\",\"value\":\"db.example.com\"},{\"name\":\"port\",\"label\":\"端口\",\"type\":\"input\",\"value\":\"3306\"}]"
  }
}
```

### 说明

- 返回的 `define` 中每个字段已填入当前账户的配置值
- 前端可直接用此数据渲染编辑表单

---

## 调用流程

```
1. 获取组件表单定义 → GET /account/{componentId}
2. 用户填写表单
3. 保存账户 → POST /account 或 POST /account/extend/save
4. 编辑时获取已有值 → GET /account/{componentId}/{accountId}
5. 查询账户列表 → GET /account/list/{projectId}/{componentId}?title=
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
