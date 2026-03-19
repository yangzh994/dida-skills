---
name: dida-gray-release
description: 嘀嗒iPaaS平台灰度发布管理接口。支持灰度功能版本管理、流量配置、切基操作和操作日志查询。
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
    - gray-release
---

# 嘀嗒灰度发布管理 Skill

管理嘀嗒iPaaS平台中的灰度发布功能，包括灰度版本管理和流量分配控制。

## 基础路径

- 灰度功能: `/gray/function`
- 流量版本: `/gray/traffic`

## API 接口

### 灰度功能管理

#### 保存灰度功能

- 方法: `POST /gray/function`
- 请求体: `FunctionGrayDTO` (JSON)
- 返回: `ResponseDto<FunctionGrayDTO>`

#### 根据ID获取灰度功能

- 方法: `GET /gray/function/{id}`
- 参数: `id` (Long) - 主键ID
- 返回: `ResponseDto<FunctionGrayDTO>`

#### 根据功能ID获取灰度列表

- 方法: `GET /gray/function/function/{functionId}`
- 参数: `functionId` (Long) - 关联功能ID
- 返回: `ResponseDto<List<FunctionGrayDTO>>`

#### 根据功能ID和基版标志获取

- 方法: `GET /gray/function/function/{functionId}/base/{baseFlag}`
- 参数: `functionId` (Long), `baseFlag` (Boolean)
- 返回: `ResponseDto<FunctionGrayDTO>`

#### 根据Plus ID获取灰度功能

- 方法: `GET /gray/function/plus/{plusId}`
- 参数: `plusId` (Long)
- 返回: `ResponseDto<FunctionGrayDTO>`

#### 根据基版标志获取列表

- 方法: `GET /gray/function/base/{baseFlag}`
- 参数: `baseFlag` (Boolean)
- 返回: `ResponseDto<List<FunctionGrayDTO>>`

#### 删除灰度功能

- 方法: `DELETE /gray/function/{id}`
- 参数: `id` (Long)
- 返回: `ResponseDto<Void>`

#### 获取可选择的灰度功能列表

- 方法: `GET /gray/function/selectable?trafficId={trafficId}`
- 参数: `trafficId` (Long, 可选) - 当前灰度版本ID
- 返回: `ResponseDto<List<FunctionGrayDTO>>`
- 说明: 返回未切基且未被其他灰度版本关联的功能

### 流量版本管理

#### 保存流量版本

- 方法: `POST /gray/traffic`
- 请求体: `FunctionTrafficDTO` (JSON)
- 返回: `ResponseDto<FunctionTrafficDTO>`

#### 根据ID获取流量版本

- 方法: `GET /gray/traffic/{id}`
- 参数: `id` (Long)
- 返回: `ResponseDto<FunctionTrafficDTO>`

#### 根据版本号获取

- 方法: `GET /gray/traffic/version/{versionCode}`
- 参数: `versionCode` (String)
- 返回: `ResponseDto<FunctionTrafficDTO>`

#### 根据状态获取列表

- 方法: `GET /gray/traffic/status/{status}`
- 参数: `status` (String)
- 返回: `ResponseDto<List<FunctionTrafficDTO>>`

#### 获取当前生效版本

- 方法: `GET /gray/traffic/effective`
- 返回: `ResponseDto<List<FunctionTrafficDTO>>`

#### 获取所有流量版本

- 方法: `GET /gray/traffic/list`
- 返回: `ResponseDto<List<FunctionTrafficDTO>>`

#### 分页查询流量版本

- 方法: `GET /gray/traffic/page`
- 参数: `status` (String, 可选), `keyword` (String, 可选), `page` (Integer, 默认1), `pageSize` (Integer, 默认10)
- 返回: `ResponseDto<PageDTO<FunctionTrafficDTO>>`

#### 删除流量版本

- 方法: `DELETE /gray/traffic/{id}`
- 参数: `id` (Long)
- 返回: `ResponseDto<Void>`

#### 获取可添加的项目列表

- 方法: `GET /gray/traffic/selectable-projects?trafficId={trafficId}`
- 参数: `trafficId` (Long, 可选)
- 返回: `ResponseDto<List<ProjectDTO>>`

#### 手动切换到基版

- 方法: `POST /gray/traffic/{id}/switch-base`
- 参数: `id` (Long) - 流量配置ID
- 返回: `ResponseDto<SwitchBaseResultDTO>`

#### 获取操作日志

- 方法: `GET /gray/traffic/{id}/logs`
- 参数: `id` (Long) - 流量配置ID
- 返回: `ResponseDto<List<FunctionTrafficLogDTO>>`

## 使用方式

```bash
bash skills/dida-gray-release/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 获取当前生效版本
bash skills/dida-gray-release/scripts/api.sh traffic-effective

# 切换到基版
bash skills/dida-gray-release/scripts/api.sh traffic-switch 1

# 查看操作日志
bash skills/dida-gray-release/scripts/api.sh traffic-logs 1
```

## 文件结构

```
dida-gray-release/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 创建和管理灰度功能版本
- 配置流量分配策略
- 执行灰度切基操作
- 查看灰度发布操作日志
- 管理灰度版本的生命周期
