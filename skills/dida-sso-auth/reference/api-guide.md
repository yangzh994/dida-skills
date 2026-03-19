# SSO认证 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| SSO请求 | * | /monitor/sso/* | SSO统一处理入口 |
| 登录信息 | * | /monitor/sso/info | 获取当前登录用户信息 |
| 用户信息 | GET | /monitor/sso/user | 获取用户详细信息 |

---

## 1. SSO统一处理入口

Sa-Token SSO客户端的统一处理入口，处理SSO登录回调等。

### 请求

```bash
curl -s "http://localhost:8080/monitor/sso/"
```

### 说明

- 此接口由Sa-Token SSO框架自动处理
- 支持所有HTTP方法
- 处理SSO登录、回调、注销等流程

---

## 2. 获取登录信息

### 请求

```bash
curl -s -H "satoken: <sa-token-value>" \
  "http://localhost:8080/monitor/sso/info"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "userId": "user001",
    "username": "张三",
    "roles": ["admin"]
  }
}
```

---

## 3. 获取用户详细信息

### 请求

```bash
curl -s -H "satoken: <sa-token-value>" \
  "http://localhost:8080/monitor/sso/user"
```

### 成功响应

返回用户详细信息对象。

### 未登录响应 (401)

```
SC_UNAUTHORIZED
```

---

## 认证说明

- 使用 Sa-Token 框架进行SSO认证
- Token名称: `satoken`
- 活跃超时时间: 30天
- SSO服务端地址: `https://devops.z-trip.cn/devops/api`

## 调用流程

```
1. 用户访问系统 → 重定向到SSO登录页
2. SSO登录成功 → 回调 /monitor/sso/*
3. 获取登录信息 → GET /monitor/sso/info
4. 获取用户详情 → GET /monitor/sso/user
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 401 | 未登录 |
