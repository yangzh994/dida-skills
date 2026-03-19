---
name: dida-ai-assistant
description: 嘀嗒iPaaS平台AI辅助接口。支持QL表达式AI生成和AI聊天流式对话。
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
    - ai
---

# 嘀嗒AI辅助 Skill

利用AI能力辅助嘀嗒iPaaS平台的表达式编写和智能问答。

## 基础路径

`/ai`

## API 接口

### AI生成QL表达式

- 方法: `POST /ai/generate`
- 请求体: `QLExpressGenerateDTO` (JSON)
  ```json
  {
    "content": "用自然语言描述你需要的表达式逻辑"
  }
  ```
- 返回: `ResponseDto<String>` - 生成的QL表达式

### AI聊天流式接口 (GET)

- 方法: `GET /ai/chat/stream`
- Content-Type: `text/event-stream;charset=UTF-8`
- 参数:
  - `flowId` (Long, 可选) - 流程ID（提供上下文）
  - `question` (String) - 聊天问题
- 返回: SSE (Server-Sent Events) 流
  - `message` 事件: 增量内容
  - `done` 事件: `[DONE]` 完成信号
  - `error` 事件: 错误信息

### AI聊天流式接口 (POST)

- 方法: `POST /ai/chat/stream`
- Content-Type: `text/event-stream;charset=UTF-8`
- 请求体: `AiChatRequestDTO` (JSON)
  ```json
  {
    "flowId": 123,
    "question": "你的问题"
  }
  ```
- 返回: SSE 流（同GET接口）

## 使用方式

```bash
bash skills/dida-ai-assistant/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# AI生成QL表达式
bash skills/dida-ai-assistant/scripts/api.sh generate "将字符串转为大写"

# AI聊天
bash skills/dida-ai-assistant/scripts/api.sh chat "如何配置HTTP触发器" 123
```

## 文件结构

```
dida-ai-assistant/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 通过自然语言描述自动生成QL表达式
- 与AI助手进行流程相关的智能问答
- 获取流程编排建议和问题解答
