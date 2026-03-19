---
name: dida-start-event
description: 嘀嗒iPaaS平台事件触发接口。通过事件启动流程执行。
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
    - event
---

# 嘀嗒事件触发 Skill

通过事件机制触发嘀嗒iPaaS流程的执行。

## 基础路径

`/event`

## API 接口

### 触发流程启动事件

- 方法: `POST /event/start`
- 请求体: `StartEventDTO` (JSON)
  ```json
  {
    "flowId": 123,
    "payload": { ... }
  }
  ```
- 返回: `void`
- 说明: 异步触发指定流程的执行

## 使用方式

```bash
bash skills/dida-start-event/scripts/api.sh start <json>
```

**示例**：

```bash
bash skills/dida-start-event/scripts/api.sh start '{"flowId":123,"payload":{"key":"value"}}'
```

## 文件结构

```
dida-start-event/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 通过API事件触发流程执行
- 外部系统回调触发集成流程
