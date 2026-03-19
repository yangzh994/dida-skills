---
name: dida-system-monitor
description: 嘀嗒iPaaS平台系统监控接口。查看ForkJoinPool线程池运行状态。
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
    - monitor
---

# 嘀嗒系统监控 Skill

监控嘀嗒iPaaS平台的系统运行状态。

## 基础路径

`/fork`

## API 接口

### 查看ForkJoinPool信息

- 方法: `GET /fork/pool/info`
- 返回: `String` - "success"
- 说明: 在服务端日志中输出ForkJoinPool的活跃线程数、队列大小和池大小

## 使用方式

```bash
bash skills/dida-system-monitor/scripts/api.sh pool-info
```

## 文件结构

```
dida-system-monitor/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 监控系统线程池运行状态
- 排查线程池相关性能问题
