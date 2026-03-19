---
name: dida-partner-info
description: 嘀嗒iPaaS平台合作伙伴信息接口。支持查询所有合作伙伴信息。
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
    - partner
---

# 嘀嗒合作伙伴信息 Skill

查询嘀嗒iPaaS平台中的合作伙伴信息。

## 基础路径

`/partner/info`

## API 接口

### 获取所有合作伙伴信息

- 方法: `GET /partner/info/all?name={name}`
- 参数: `name` (String, 可选) - 合作伙伴名称搜索
- 返回: `ResponseDto<List<PartnerInfoDTO>>`

## 使用方式

```bash
bash skills/dida-partner-info/scripts/api.sh all [name]
```

**示例**：

```bash
# 获取所有合作伙伴
bash skills/dida-partner-info/scripts/api.sh all

# 按名称搜索
bash skills/dida-partner-info/scripts/api.sh all "某公司"
```

## 文件结构

```
dida-partner-info/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 查询平台中的合作伙伴列表
- 按名称搜索特定合作伙伴
