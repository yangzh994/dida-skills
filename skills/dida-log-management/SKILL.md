---
name: dida-log-management
description: 嘀嗒iPaaS平台日志管理接口。支持ES日志查询、触发器日志查询，支持分页和多条件筛选。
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
    - log
---

# 嘀嗒日志管理 Skill

查询嘀嗒iPaaS平台中的运行日志和触发器日志，用于流程执行监控和问题排查。

## 基础路径

`/log`

## API 接口

### ES 日志查询

#### 分页查询ES日志

- 方法: `GET /log/es/log/{flowId}`
- 参数:
  - `flowId` (Long) - 流程ID
  - `runId` (String, 可选) - 运行ID
  - `traceId` (String, 可选) - 追踪ID
  - `status` (String, 可选) - 状态
  - `search` (String, 可选) - 搜索关键词
  - `startTime` (String, 可选) - 开始时间
  - `endTime` (String, 可选) - 结束时间
  - `page` (Integer, 默认1) - 页码
  - `pageSize` (Integer, 默认20) - 每页数量
- 返回: `ResponseDto<PageDTO<LogDTO>>`

#### 查询日志详情

- 方法: `GET /log/es/log/detail?id={id}`
- 参数: `id` (String) - 日志ID
- 返回: `ResponseDto<LogDTO>`

### 触发器日志查询

#### 分页查询触发器日志

- 方法: `GET /log/trigger/log/{flowId}`
- 参数:
  - `flowId` (Long) - 流程ID
  - `runId` (String, 可选) - 运行ID
  - `page` (Integer, 默认1) - 页码
  - `pageSize` (Integer, 默认20) - 每页数量
- 返回: `ResponseDto<PageDTO<TriggerLogDTO>>`

## 使用方式

```bash
bash skills/dida-log-management/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 查询流程日志
bash skills/dida-log-management/scripts/api.sh es-log 123

# 查询日志详情
bash skills/dida-log-management/scripts/api.sh es-detail "log_id_xxx"

# 查询触发器日志
bash skills/dida-log-management/scripts/api.sh trigger-log 123
```

## 文件结构

```
dida-log-management/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 查询流程执行日志进行问题排查
- 按运行ID或追踪ID定位特定执行记录
- 按时间范围和状态筛选日志
- 查看触发器的执行历史
