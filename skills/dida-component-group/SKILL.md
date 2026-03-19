---
name: dida-component-group
description: 嘀嗒iPaaS平台组件分组管理接口。支持组件分组的CRUD、按名称查询和分组聚合查询。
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
    - component
    - group
---

# 嘀嗒组件分组管理 Skill

管理嘀嗒iPaaS平台中的组件分组，包括分组的增删改查、按名称筛选和分组聚合视图。

## 基础路径

`/component/group`

## API 接口

### 分组 CRUD

#### 保存组件分组

- 方法: `POST /component/group/save`
- 请求体: `ComponentGroupDTO` (JSON)
- 返回: `ResponseDto<ComponentGroupDTO>`

#### 删除组件分组

- 方法: `DELETE /component/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<Boolean>`

#### 根据ID获取组件分组

- 方法: `GET /component/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<ComponentGroupDTO>`

#### 获取所有组件分组列表

- 方法: `GET /component/group/list`
- 返回: `ResponseDto<List<ComponentGroupDTO>>`

### 查询

#### 按名称查询组件分组

- 方法: `GET /component/group/list/name`
- 参数: `name` (String, query) - 分组名称
- 返回: `ResponseDto<List<ComponentGroupDTO>>`

#### 获取分组后的所有组件

- 方法: `GET /component/group/grouped`
- 返回: `ResponseDto<List<ComponentGroupDTO>>`

## 使用方式

```bash
bash skills/dida-component-group/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取所有分组
bash skills/dida-component-group/scripts/api.sh list

# 获取分组详情
bash skills/dida-component-group/scripts/api.sh get 1

# 按名称搜索
bash skills/dida-component-group/scripts/api.sh search "HTTP"

# 获取分组聚合视图
bash skills/dida-component-group/scripts/api.sh grouped
```

## 文件结构

```
dida-component-group/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 管理组件的分类分组
- 按名称快速查找组件分组
- 获取分组聚合视图，查看每个分组下的组件
- 创建新分组用于组织自定义组件
