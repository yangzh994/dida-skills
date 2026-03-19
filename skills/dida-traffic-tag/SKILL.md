---
name: dida-traffic-tag
description: 嘀嗒iPaaS平台流量标签接口。根据HTTP请求获取合作伙伴ID用于流量路由。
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
    - traffic
---

# 嘀嗒流量标签 Skill

通过HTTP请求信息获取流量标签，用于流量路由和合作伙伴识别。

## 基础路径

`/traffic/tag/`

## API 接口

### 获取合作伙伴ID

- 方法: `GET/POST /traffic/tag/get/partner`
- 说明: 根据请求的Referer头、查询参数和请求体来识别合作伙伴
- 返回: `String` - 合作伙伴ID（未找到返回空字符串）

## 使用方式

```bash
bash skills/dida-traffic-tag/scripts/api.sh get-partner
```

## 文件结构

```
dida-traffic-tag/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 根据HTTP请求识别流量来源
- 获取合作伙伴ID用于流量路由决策
