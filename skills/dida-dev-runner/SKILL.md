---
name: dida-dev-runner
description: 嘀嗒iPaaS平台开发调试接口。支持立即运行流程进行调试测试。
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
    - dev
---

# 嘀嗒开发调试 Skill

在开发环境中立即运行嘀嗒iPaaS流程，用于快速测试和调试。

## 基础路径

`/dev`

## API 接口

### 立即运行流程

- 方法: `POST /dev/flow/{flowId}`
- 参数: `flowId` (Long) - 流程ID
- 请求体: `Map<String, Object>` (JSON) - 运行参数
  ```json
  {
    "param1": "value1",
    "param2": "value2"
  }
  ```
- 返回: `ResponseDto<Void>`

## 使用方式

```bash
bash skills/dida-dev-runner/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 立即运行流程
bash skills/dida-dev-runner/scripts/api.sh run 123

# 带参数运行
bash skills/dida-dev-runner/scripts/api.sh run 123 '{"param1":"value1"}'
```

## 文件结构

```
dida-dev-runner/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 在开发阶段快速测试流程
- 传入自定义参数调试流程执行
