---
name: dida-sso-auth
description: 嘀嗒iPaaS平台SSO单点登录接口。支持SSO认证、用户信息获取和登录状态查询。
license: MIT
compatibility:
  - opencode
  - claude-code
metadata:
  audience: developers
  workflow: dida-development
  version: 1.0.0
  tags:
    - dida
    - ipaas
    - sso
---

# 嘀嗒SSO认证 Skill

管理嘀嗒iPaaS平台的单点登录（SSO）认证流程。

## 基础路径

`/monitor/sso`

## API 接口

### SSO请求处理

- 方法: `GET/POST /monitor/sso/*`
- 说明: 处理SSO认证流程的通用入口
- 返回: `ResponseDto<Object>`

### 获取登录信息

- 方法: `GET/POST /monitor/sso/info`
- 返回: `ResponseDto<Object>` - 当前登录用户的SSO信息（SsoClientLoginDO）

### 获取用户信息

- 方法: `GET /monitor/sso/user`
- 返回: 用户信息对象
- 说明: 未登录时返回 HTTP 401

## 使用方式

```bash
bash skills/dida-sso-auth/scripts/api.sh <action>
```

**示例**：

```bash
# 获取登录信息
bash skills/dida-sso-auth/scripts/api.sh info

# 获取用户信息
bash skills/dida-sso-auth/scripts/api.sh user
```

## 文件结构

```
dida-sso-auth/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- SSO单点登录认证
- 获取当前登录用户信息
- 验证用户登录状态
