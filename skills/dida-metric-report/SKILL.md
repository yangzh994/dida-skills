---
name: dida-metric-report
description: 嘀嗒iPaaS平台指标报表接口。获取Quick BI报表页面信息。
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
    - metric
---

# 嘀嗒指标报表 Skill

获取嘀嗒iPaaS平台的数据指标报表。

## 基础路径

`/metric`

## API 接口

### 获取报表

- 方法: `GET /metric/report`
- 返回: `ResponseDto<String>` - 报表页面信息

## 使用方式

```bash
bash skills/dida-metric-report/scripts/api.sh report
```

## 文件结构

```
dida-metric-report/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 获取平台运行指标报表
- 查看Quick BI数据分析页面
