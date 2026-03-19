---
name: dida-flow-plus-management
description: 嘀嗒iPaaS平台Flow Plus（增强流程）管理接口。支持增强流程的CRUD、部署、调试、导入导出和状态查询。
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
    - flow-plus
---

# 嘀嗒增强流程管理 Skill

管理嘀嗒iPaaS平台中的增强流程（Flow Plus），包括流程编排、部署、调试运行和结果查看。

## 基础路径

- 流程管理: `/plus/flow/route`
- 调试运行: `/plus/flow/route/dev`

## API 接口

### 流程 CRUD

#### 保存增强流程

- 方法: `POST /plus/flow/route`
- 请求体: `FlowInfoPlusDTO` (JSON)
- 返回: `ResponseDto<FlowInfoPlusDTO>`

#### 删除增强流程

- 方法: `DELETE /plus/flow/route/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoPlusDTO>`

#### 获取增强流程详情

- 方法: `GET /plus/flow/route/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoPlusDTO>`

#### 复制增强流程

- 方法: `POST /plus/flow/route/copy/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoPlusDTO>`

### 列表查询

#### 分页查询流程列表

- 方法: `GET /plus/flow/route/list`
- 参数: `name` (String, 可选), `status` (Integer, 可选), `page` (Integer, 默认1), `pageSize` (Integer, 默认10)
- 返回: `ResponseDto<PageDTO<FlowInfoPlusDTO>>`

#### 按类型查询流程列表

- 方法: `GET /plus/flow/route/list/type/{type}`
- 参数: `type` (Integer) - 流程类型（0=有触发器, 1=无触发器）
- 返回: `ResponseDto<List<FlowInfoPlusDTO>>`

#### 查询全部流程

- 方法: `GET /plus/flow/route/list/all`
- 返回: `ResponseDto<List<FlowInfoPlusDTO>>`

### 部署管理

#### 部署增强流程

- 方法: `POST /plus/flow/route/deploy/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoPlusDTO>`

#### 取消部署

- 方法: `POST /plus/flow/route/unDeploy/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<FlowInfoPlusDTO>`

### 导入导出

#### 导出增强流程

- 方法: `GET /plus/flow/route/export/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: JSON文件下载 (attachment)

#### 导入增强流程

- 方法: `POST /plus/flow/route/import`
- Content-Type: `multipart/form-data`
- 参数: `file` (MultipartFile) - JSON文件
- 返回: `ResponseDto<FlowInfoPlusDTO>`

### 调试运行

#### 启动调试运行

- 方法: `POST /plus/flow/route/dev/start/{id}`
- 参数: `id` (Long) - 流程ID
- 请求体: `MessageDTO` (JSON)
- 返回: `ResponseDto<Void>`

#### 查询运行状态

- 方法: `GET /plus/flow/route/dev/status/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<String>`

#### 停止运行

- 方法: `POST /plus/flow/route/dev/stop/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<Void>`

#### 获取节点执行结果

- 方法: `GET /plus/flow/route/dev/results/{id}`
- 参数: `id` (Long) - 流程实例ID
- 返回: `ResponseDto<List<FlowNodeResult>>`

## 使用方式

```bash
bash skills/dida-flow-plus-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 查询全部增强流程
bash skills/dida-flow-plus-management/scripts/api.sh list-all

# 部署流程
bash skills/dida-flow-plus-management/scripts/api.sh deploy 1

# 启动调试运行
bash skills/dida-flow-plus-management/scripts/api.sh dev-start 1 '{"key":"value"}'

# 查询运行状态
bash skills/dida-flow-plus-management/scripts/api.sh dev-status 1
```

## 文件结构

```
dida-flow-plus-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 创建和管理增强流程编排
- 部署增强流程到生产环境
- 调试运行流程并查看每个节点的执行结果
- 导入导出增强流程配置
