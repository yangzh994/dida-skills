---
name: dida-express-debug
description: 嘀嗒iPaaS平台表达式调试接口。支持QL表达式校验和运行调试。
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
    - express
---

# 嘀嗒表达式调试 Skill

调试和验证嘀嗒iPaaS平台中的QL表达式。

## 基础路径

`/express`

## API 接口

### 校验表达式

- 方法: `POST /express/valid`
- 请求体: `ExpressDTO` (JSON)
  ```json
  {
    "express": "你的QL表达式"
  }
  ```
- 返回: `ResponseDto<Boolean>` - 是否合法

### 运行表达式

- 方法: `POST /express/run`
- 请求体: `ExpressDTO` (JSON)
- 返回: `ResponseDto<Object>` - 表达式执行结果

## 使用方式

```bash
bash skills/dida-express-debug/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 校验表达式
bash skills/dida-express-debug/scripts/api.sh valid "1+1"

# 运行表达式
bash skills/dida-express-debug/scripts/api.sh run '{"express":"1+1"}'
```

## 文件结构

```
dida-express-debug/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 验证QL表达式语法是否正确
- 调试运行表达式查看执行结果
