---
name: dida-custom-function-group
description: 嘀嗒iPaaS平台自定义函数分组管理接口。支持自定义函数分组的CRUD操作。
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
    - custom-function
    - group
---

# 嘀嗒自定义函数分组管理 Skill

管理嘀嗒iPaaS平台中的自定义函数分组，包括分组的增删改查。

## 基础路径

`/custom/function/group`

## API 接口

### 分组 CRUD

#### 保存自定义函数分组

- 方法: `POST /custom/function/group/save`
- 请求体: `CustomFunctionGroupDTO` (JSON)
- 返回: `ResponseDto<CustomFunctionGroupDTO>`

#### 删除自定义函数分组

- 方法: `DELETE /custom/function/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<CustomFunctionGroupDTO>`

#### 根据ID获取分组

- 方法: `GET /custom/function/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<CustomFunctionGroupDTO>`

#### 获取所有分组列表

- 方法: `GET /custom/function/group/list`
- 返回: `ResponseDto<List<CustomFunctionGroupDTO>>`

## 使用方式

```bash
bash skills/dida-custom-function-group/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取所有分组
bash skills/dida-custom-function-group/scripts/api.sh list

# 获取分组详情
bash skills/dida-custom-function-group/scripts/api.sh get 1

# 保存分组
echo '{"name":"数据转换"}' | bash skills/dida-custom-function-group/scripts/api.sh save
```

## 文件结构

```
dida-custom-function-group/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 管理自定义函数的分类分组
- 创建新分组用于组织自定义函数
- 查看和维护分组结构
