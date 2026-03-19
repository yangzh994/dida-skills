---
name: dida-flow-route
description: 嘀嗒iPaaS平台流程路由查询接口。支持根据流程ID获取HTTP路由信息。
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
    - route
---

# 嘀嗒流程路由查询 Skill

查询嘀嗒iPaaS平台中流程的HTTP路由信息。

## 基础路径

`/flow/route`

## API 接口

### 路由查询

#### 根据流程ID获取路由信息

- 方法: `GET /flow/route/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 返回: `ResponseDto<FlowHttpRouteDTO>`

## 使用方式

```bash
bash skills/dida-flow-route/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取流程路由信息
bash skills/dida-flow-route/scripts/api.sh get 1
```

## 文件结构

```
dida-flow-route/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 查询流程对外暴露的HTTP路由地址
- 获取流程的URI信息用于外部调用
- 调试流程的HTTP触发路径
