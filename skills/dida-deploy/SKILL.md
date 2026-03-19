---
name: dida-deploy
description: 嘀嗒iPaaS平台流程部署管理接口。支持流程的部署和停止操作。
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
    - deploy
    - flow
---

# 嘀嗒流程部署管理 Skill

管理嘀嗒iPaaS平台中流程的部署和停止操作。

## 基础路径

`/flow`

## API 接口

### 部署管理

#### 部署流程

- 方法: `POST /flow/deploy/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 返回: `ResponseDto<List<String>>` - 部署结果信息列表

#### 停止流程

- 方法: `POST /flow/undeploy/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 返回: `ResponseDto<Void>`

## 使用方式

```bash
bash skills/dida-deploy/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 部署流程
bash skills/dida-deploy/scripts/api.sh deploy 1

# 停止流程
bash skills/dida-deploy/scripts/api.sh undeploy 1
```

## 文件结构

```
dida-deploy/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 将设计好的流程部署到运行环境
- 停止正在运行的流程
- 流程上线/下线管理
