---
name: dida-function-management
description: 嘀嗒iPaaS平台函数管理接口。支持组件函数的CRUD、输出刷新、导入导出，以及Plus函数的输出管理。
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
    - function
---

# 嘀嗒函数管理 Skill

管理嘀嗒iPaaS平台中的组件函数。函数是组件的具体操作实现。

## 基础路径

- 函数管理: `/function`
- Plus函数: `/plus/function`

## API 接口

### 函数 CRUD

#### 获取函数列表

- 方法: `GET /function/list/{componentId}?title={title}`
- 参数: `componentId` (Long) - 组件ID, `title` (String, 可选) - 标题搜索
- 返回: `ResponseDto<List<FunctionDTO>>`

#### 按类型获取函数列表

- 方法: `GET /function/list/{componentId}/{type}`
- 参数: `componentId` (Long) - 组件ID, `type` (Integer) - 函数类型
- 返回: `ResponseDto<List<FunctionDTO>>`

#### 按多个组件ID获取函数列表

- 方法: `POST /function/list/componentIds`
- 请求体: `List<Long>` (JSON) - 组件ID列表
- 返回: `ResponseDto<List<FunctionDTO>>`

#### 获取函数详情

- 方法: `GET /function/{functionId}`
- 参数: `functionId` (Long) - 函数ID
- 返回: `ResponseDto<FunctionDTO>`

#### 根据组件ID和编码获取函数

- 方法: `GET /function/{componentId}/{code}`
- 参数: `componentId` (Long) - 组件ID, `code` (String) - 函数编码
- 返回: `ResponseDto<FunctionDTO>`

#### 保存函数

- 方法: `POST /function/save`
- 请求体: `FunctionDTO` (JSON)
- 返回: `ResponseDto<FunctionDTO>`

#### 删除函数

- 方法: `DELETE /function/{functionId}`
- 参数: `functionId` (Long) - 函数ID
- 返回: `ResponseDto<FunctionDTO>`

### 输出管理

#### 刷新函数输出

- 方法: `GET /function/refreshOutput/{componentId}/{code}/{accountId}/{flowId}`
- 参数: `componentId` (Long), `code` (String), `accountId` (Long), `flowId` (Long)
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

#### 获取函数输出变量

- 方法: `GET /function/output/{functionId}/{plusId}`
- 参数: `functionId` (Long), `plusId` (Long)
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

### 导入导出

#### 导出函数

- 方法: `GET /function/export/{id}`
- 参数: `id` (Long) - 函数ID
- 返回: JSON文件下载 (attachment)

#### 导入函数

- 方法: `POST /function/import`
- Content-Type: `multipart/form-data`
- 参数: `file` (MultipartFile) - JSON文件, `componentId` (Long) - 目标组件ID
- 返回: `ResponseDto<FunctionDTO>`

### Plus 函数管理

#### 刷新Plus函数输出

- 方法: `POST /plus/function/refreshOutput`
- 请求体: `PlusFunctionOutputRefreshDTO` (JSON)
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

#### 刷新环境配置输出

- 方法: `POST /plus/function/env/config/{id}`
- 参数: `id` (Long) - 环境ID
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

#### Foreach迭代输出

- 方法: `POST /plus/function/foreach/iteration/output`
- 请求体: `ForeachIterationDTO` (JSON)
- 返回: `ResponseDto<RefreshFunctionOutputDTO>`

## 使用方式

```bash
bash skills/dida-function-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取组件下的函数列表
bash skills/dida-function-management/scripts/api.sh list 100

# 刷新函数输出
bash skills/dida-function-management/scripts/api.sh refresh-output 1

# 导出函数
bash skills/dida-function-management/scripts/api.sh export 100
```

## 文件结构

```
dida-function-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 管理组件下的函数定义
- 刷新函数的输出结构用于流程编排
- 导入导出函数配置
- 管理Plus流程中的函数输出
