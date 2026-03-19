---
name: dida-plus-function
description: 嘀嗒iPaaS平台Plus函数管理接口。支持Plus函数输出刷新、环境配置更新和foreach迭代输出。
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
    - plus
    - function
---

# 嘀嗒Plus函数管理 Skill

管理嘀嗒iPaaS平台中Plus函数的输出刷新、环境配置和迭代输出。

## 基础路径

`/plus/function`

## API 接口

### 输出管理

#### 刷新函数输出

- 方法: `POST /plus/function/refreshOutput`
- 请求体: `PlusFunctionOutputRefreshDTO` (JSON)
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

#### 更新环境配置

- 方法: `POST /plus/function/env/config/{id}`
- 参数: `id` (Long) - 环境ID
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

#### Foreach迭代输出

- 方法: `POST /plus/function/foreach/iteration/output`
- 请求体: `ForeachIterationDTO` (JSON)
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

## 使用方式

```bash
bash skills/dida-plus-function/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 刷新函数输出
echo '{"functionId":1,"flowId":10}' | bash skills/dida-plus-function/scripts/api.sh refresh

# 更新环境配置
bash skills/dida-plus-function/scripts/api.sh env-config 1

# Foreach迭代输出
echo '{"functionId":1,"iterationIndex":0}' | bash skills/dida-plus-function/scripts/api.sh foreach
```

## 文件结构

```
dida-plus-function/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 刷新Plus函数的输出信息以获取最新状态
- 更新指定环境的配置信息
- 处理foreach循环节点的迭代输出
