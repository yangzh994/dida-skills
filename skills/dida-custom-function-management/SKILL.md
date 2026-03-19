---
name: dida-custom-function-management
description: 嘀嗒iPaaS平台自定义函数管理接口。支持自定义函数和函数分组的CRUD、发布和取消发布。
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
---

# 嘀嗒自定义函数管理 Skill

管理嘀嗒iPaaS平台中的自定义函数和函数分组。自定义函数允许用户扩展平台的数据处理能力。

## 基础路径

- 自定义函数: `/custom/function`
- 函数分组: `/custom/function/group`

## API 接口

### 自定义函数管理

#### 创建/保存自定义函数

- 方法: `POST /custom/function/save`
- 请求体: `CustomFunctionDTO` (JSON)
- 返回: `ResponseDto<CustomFunctionDTO>`

#### 发布自定义函数

- 方法: `POST /custom/function/publish/{id}`
- 参数: `id` (Long) - 函数ID
- 返回: `ResponseDto<CustomFunctionDTO>`

#### 取消发布自定义函数

- 方法: `POST /custom/function/unPublish/{id}`
- 参数: `id` (Long) - 函数ID
- 返回: `ResponseDto<CustomFunctionDTO>`

#### 删除自定义函数

- 方法: `DELETE /custom/function/{id}`
- 参数: `id` (Long) - 函数ID
- 返回: `ResponseDto<CustomFunctionDTO>`

#### 获取自定义函数详情

- 方法: `GET /custom/function/{id}`
- 参数: `id` (Long) - 函数ID
- 返回: `ResponseDto<CustomFunctionDTO>`

#### 按分组查询函数列表

- 方法: `GET /custom/function/list/group/{groupId}`
- 参数: `groupId` (Long) - 分组ID
- 返回: `ResponseDto<List<CustomFunctionDTO>>`

#### 获取已发布函数列表

- 方法: `GET /custom/function/publish/list`
- 返回: `ResponseDto<List<CustomFunctionVO>>`
- 说明: 返回平台中可使用的已发布函数

### 函数分组管理

#### 保存函数分组

- 方法: `POST /custom/function/group/save`
- 请求体: `CustomFunctionGroupDTO` (JSON)
- 返回: `ResponseDto<CustomFunctionGroupDTO>`

#### 删除函数分组

- 方法: `DELETE /custom/function/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<CustomFunctionGroupDTO>`

#### 获取分组详情

- 方法: `GET /custom/function/group/{id}`
- 参数: `id` (Long) - 分组ID
- 返回: `ResponseDto<CustomFunctionGroupDTO>`

#### 获取所有分组列表

- 方法: `GET /custom/function/group/list`
- 返回: `ResponseDto<List<CustomFunctionGroupDTO>>`

## 使用方式

```bash
bash skills/dida-custom-function-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取已发布函数列表
bash skills/dida-custom-function-management/scripts/api.sh published

# 发布函数
bash skills/dida-custom-function-management/scripts/api.sh publish 1
```

## 文件结构

```
dida-custom-function-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 创建自定义数据处理函数
- 发布函数供流程编排使用
- 管理函数分组进行分类组织
