---
name: dida-account-management
description: 嘀嗒iPaaS平台账户管理接口。支持连接器账户的创建、查询、编辑和表单定义获取。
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
    - account
---

# 嘀嗒账户管理 Skill

管理嘀嗒iPaaS平台中的连接器账户。账户用于存储第三方系统的认证凭据和连接配置。

## 基础路径

`/account`

## API 接口

### 获取账号列表

- 方法: `GET /account/list/{projectId}/{componentId}?title={title}`
- 参数: `projectId` (Long) - 项目ID, `componentId` (Long) - 组件ID, `title` (String) - 标题搜索
- 返回: `ResponseDto<List<AccountDTO>>`

### 保存账户

- 方法: `POST /account`
- 请求体: `AccountDTO` (JSON)
- 返回: `ResponseDto<AccountDTO>`

### 保存账户（扩展）

- 方法: `POST /account/extend/save`
- 请求体: `AccountExtendDTO` (JSON)
- 返回: `ResponseDto<AccountDTO>`

### 获取账户表单定义

- 方法: `GET /account/{componentId}`
- 参数: `componentId` (Long) - 组件ID
- 返回: `ResponseDto<AccountExtendDTO>`
- 说明: 返回组件对应的账户配置表单定义

### 获取账户编辑信息

- 方法: `GET /account/{componentId}/{accountId}`
- 参数: `componentId` (Long) - 组件ID, `accountId` (Long) - 账户ID
- 返回: `ResponseDto<AccountExtendDTO>`
- 说明: 返回带有已填值的账户表单定义

## 使用方式

```bash
bash skills/dida-account-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取账号列表
bash skills/dida-account-management/scripts/api.sh list 1 100

# 获取账户表单定义
bash skills/dida-account-management/scripts/api.sh form 100
```

## 文件结构

```
dida-account-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 为连接器组件创建和管理认证账户
- 获取组件的账户配置表单结构
- 编辑已有账户的配置信息
