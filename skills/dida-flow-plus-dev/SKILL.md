---
name: dida-flow-plus-dev
description: 嘀嗒iPaaS平台Plus流程开发调试接口。支持Plus流程的启动调试、状态查询、停止和节点结果查看。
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
    - dev
    - debug
---

# 嘀嗒Plus流程开发调试 Skill

管理嘀嗒iPaaS平台中Plus流程的开发调试，包括启动调试、查看状态、停止运行和获取节点执行结果。

## 基础路径

`/plus/flow/route/dev`

## API 接口

### 调试管理

#### 启动调试

- 方法: `POST /plus/flow/route/dev/start/{id}`
- 参数: `id` (Long) - 流程ID
- 请求体: `MessageDTO` (JSON) - 调试消息
- 返回: `ResponseDto<Void>`

#### 查询调试状态

- 方法: `GET /plus/flow/route/dev/status/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<String>` - 当前状态

#### 停止调试

- 方法: `POST /plus/flow/route/dev/stop/{id}`
- 参数: `id` (Long) - 流程ID
- 返回: `ResponseDto<Void>`
- 说明: 通过Redis发布停止事件

#### 获取节点执行结果

- 方法: `GET /plus/flow/route/dev/results/{id}`
- 参数: `id` (Long) - 流程实例ID
- 返回: `ResponseDto<List<FlowNodeResult>>` - 各节点执行结果

## 使用方式

```bash
bash skills/dida-flow-plus-dev/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 启动调试
echo '{"body":"test"}' | bash skills/dida-flow-plus-dev/scripts/api.sh start 1

# 查看状态
bash skills/dida-flow-plus-dev/scripts/api.sh status 1

# 停止调试
bash skills/dida-flow-plus-dev/scripts/api.sh stop 1

# 获取节点结果
bash skills/dida-flow-plus-dev/scripts/api.sh results 1
```

## 文件结构

```
dida-flow-plus-dev/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 开发阶段调试Plus流程
- 查看流程各节点的执行结果
- 监控调试中的流程状态
- 停止异常的调试流程
