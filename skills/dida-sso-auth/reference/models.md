# SSO认证 - 数据模型参考

## 登录信息

SSO登录后，session中存储 `SsoClientLoginDO` 对象。

### 响应示例 - 获取登录信息

```json
{
  "code": 200,
  "data": {
    "userId": "user001",
    "userName": "张三",
    "loginTime": "2026-03-19 10:00:00"
  }
}
```

### 响应示例 - 获取用户信息

成功时返回用户信息对象，未登录时返回 HTTP 401 状态码和 `SC_UNAUTHORIZED` 字符串。

## 认证流程

1. 客户端访问 `/monitor/sso/*` 触发SSO认证流程
2. 认证成功后通过 `/monitor/sso/info` 获取登录信息
3. 通过 `/monitor/sso/user` 获取当前用户详细信息
