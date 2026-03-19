---
name: dida-component-management
description: 嘀嗒iPaaS平台组件管理接口。支持组件和组件分组的CRUD操作。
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
---

# 嘀嗒组件管理 Skill

管理嘀嗒iPaaS平台中的连接器组件和组件分组。组件是流程中的基本构建块。

## 基础路径

- 组件: `/component`
- 组件分组: `/component/group`

## API 接口

### 组件管理

#### 按分组查询组件列表

- 方法: `GET /component/list/{group}`
- 参数: `group` (String) - 组件分组（trigger/action）
- 返回: `ResponseDto<List<ComponentDTO>>`

#### 按名称查询组件列表

- 方法: `GET /component/list?name={name}`
- 参数: `name` (String, 可选, 默认空) - 组件名称
- 返回: `ResponseDto<List<ComponentDTO>>`

#### 获取组件详情

- 方法: `GET /component/{id}`
- 参数: `id` (Long) - 组件ID
- 返回: `ResponseDto<ComponentDTO>`

#### 保存组件

- 方法: `POST /component/save`
- 请求体: `ComponentDTO` (JSON)
- 返回: `ResponseDto<ComponentDTO>`

#### 删除组件

- 方法: `DELETE /component/{id}`
- 参数: `id` (Long) - 组件ID
- 返回: `ResponseDto<ComponentDTO>`

### 组件分组管理

#### 保存组件分组

- 方法: `POST /component/group/save`
- 请求体: `ComponentGroupDTO` (JSON)
- 返回: `ResponseDto<ComponentGroupDTO>`

#### 删除组件分组

- 方法: `DELETE /component/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<Boolean>`

#### 获取分组详情

- 方法: `GET /component/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<ComponentGroupDTO>`

#### 获取所有分组列表

- 方法: `GET /component/group/list`
- 返回: `ResponseDto<List<ComponentGroupDTO>>`

#### 按名称查询分组

- 方法: `GET /component/group/list/name?name={name}`
- 参数: `name` (String) - 分组名称
- 返回: `ResponseDto<List<ComponentGroupDTO>>`

#### 获取分组后的所有组件

- 方法: `GET /component/group/grouped`
- 返回: `ResponseDto<List<ComponentGroupDTO>>`
- 说明: 返回按分组组织的完整组件树

## 使用方式

```bash
bash skills/dida-component-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 查询触发器组件
bash skills/dida-component-management/scripts/api.sh list-group trigger

# 获取分组后的组件树
bash skills/dida-component-management/scripts/api.sh grouped
```

## 文件结构

```
dida-component-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 管理集成平台中的连接器组件
- 按触发器(trigger)或动作(action)分类查询组件
- 组织和管理组件分组
- 查看分组后的完整组件结构
