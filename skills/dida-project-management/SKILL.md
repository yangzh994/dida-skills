---
name: dida-project-management
description: 嘀嗒iPaaS平台项目管理接口。支持项目的创建、查询、删除和列表操作。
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
    - project
---

# 嘀嗒项目管理 Skill

管理嘀嗒iPaaS平台中的项目资源。项目是流程的顶层容器。

## 基础路径

`/project`

## API 接口

### 获取项目详情

- 方法: `GET /project/{id}`
- 参数: `id` (Long) - 项目ID
- 返回: `ResponseDto<ProjectDTO>`

### 保存项目

- 方法: `POST /project`
- 请求体: `ProjectDTO` (JSON)
- 返回: `ResponseDto<ProjectDTO>`
- 说明: 新建或更新项目信息

### 删除项目

- 方法: `DELETE /project/{id}`
- 参数: `id` (Long) - 项目ID
- 返回: `ResponseDto<ProjectDTO>`

### 获取全部项目

- 方法: `GET /project?name={name}`
- 参数: `name` (String) - 项目名称（模糊搜索）
- 返回: `ResponseDto<List<ProjectDTO>>`

## 使用方式

```bash
bash skills/dida-project-management/scripts/api.sh <action> [params...]
```

**参数说明**：

| 参数 | 必填 | 说明 |
| --- | --- | --- |
| `action` | 是 | 操作类型：list/get/save/delete |
| `params` | 视操作 | 操作相关参数 |

**示例**：

```bash
# 获取全部项目
bash skills/dida-project-management/scripts/api.sh list

# 按名称搜索
bash skills/dida-project-management/scripts/api.sh list "订单"

# 获取项目详情
bash skills/dida-project-management/scripts/api.sh get 1

# 创建项目
bash skills/dida-project-management/scripts/api.sh save '{"name":"新项目"}'
```

## 文件结构

```
dida-project-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 创建新的集成项目
- 查询和管理已有项目
- 删除不再需要的项目
- 按名称搜索项目
