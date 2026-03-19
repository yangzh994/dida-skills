---
name: dida-flow-management
description: 嘀嗒iPaaS平台流程管理接口。支持流程的CRUD、部署/停止、导入导出、模板创建、拷贝和路由查询。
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
    - flow
---

# 嘀嗒流程管理 Skill

管理嘀嗒iPaaS平台中的集成流程，包括流程的生命周期管理、部署控制和数据导入导出。

## 基础路径

`/flow`

## API 接口

### 流程 CRUD

#### 根据ID查询流程

- 方法: `GET /flow/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoDTO>`

#### 根据项目ID查询流程列表

- 方法: `GET /flow/project/{id}`
- 参数: `id` (Long) - 项目ID
- 返回: `ResponseDto<List<FlowInfoDTO>>`

#### 根据项目ID和名称查询流程

- 方法: `GET /flow/project/{id}/{name}`
- 参数: `id` (Long) - 项目ID, `name` (String) - 流程名称
- 返回: `ResponseDto<List<FlowInfoDTO>>`

#### 保存流程信息

- 方法: `POST /flow`
- 请求体: `FlowInfoDTO` (JSON)
- 返回: `ResponseDto<FlowInfoDTO>`

#### 保存流程元信息

- 方法: `POST /flow/meta`
- 请求体: `FlowInfoDTO` (JSON)
- 返回: `ResponseDto<FlowInfoDTO>`

#### 删除流程

- 方法: `DELETE /flow/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoDTO>`

### 模板与拷贝

#### 根据模板创建流程

- 方法: `POST /flow/template/create`
- 请求体: `TemplateDTO` (JSON)
- 返回: `ResponseDto<FlowInfoDTO>`

#### 拷贝流程到项目

- 方法: `POST /flow/copy`
- 请求体: `CopyProjectDTO` (JSON, validated)
- 返回: `ResponseDto<ProjectDTO>`

### 导入导出

#### 导出流程为JSON文件

- 方法: `GET /flow/export/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: JSON文件下载 (attachment)

#### 导入流程

- 方法: `POST /flow/import`
- Content-Type: `multipart/form-data`
- 参数: `file` (MultipartFile) - JSON文件, `projectId` (Long) - 目标项目ID
- 返回: `ResponseDto<FlowInfoDTO>`

### 部署管理

#### 部署流程

- 方法: `POST /flow/deploy/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 返回: `ResponseDto<List<String>>`

#### 停止流程

- 方法: `POST /flow/undeploy/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 返回: `ResponseDto<Void>`

### 路由查询

#### 根据流程ID获取路由信息

- 方法: `GET /flow/route/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 返回: `ResponseDto<FlowHttpRouteDTO>`

## 使用方式

```bash
bash skills/dida-flow-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取流程详情
bash skills/dida-flow-management/scripts/api.sh get 1

# 获取项目下的流程列表
bash skills/dida-flow-management/scripts/api.sh list 1

# 部署流程
bash skills/dida-flow-management/scripts/api.sh deploy 1

# 导出流程
bash skills/dida-flow-management/scripts/api.sh export 1
```

## 文件结构

```
dida-flow-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 创建和管理集成流程
- 部署流程到运行环境或停止运行中的流程
- 通过模板快速创建流程
- 在项目间拷贝流程
- 导入导出流程配置用于备份或迁移
- 查询流程的HTTP路由信息
