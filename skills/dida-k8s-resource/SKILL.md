---
name: dida-k8s-resource
description: 嘀嗒iPaaS平台Kubernetes资源管理接口。支持Pod列表查询和ConfigMap更新操作。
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
    - k8s
---

# 嘀嗒K8s资源管理 Skill

管理嘀嗒iPaaS平台的Kubernetes集群资源，包括Pod查询和ConfigMap配置更新。

## 基础路径

`/k8s`

## API 接口

### Pod 管理

#### 查询Pod列表

- 方法: `GET /k8s/pods?prefix={prefix}`
- 参数: `prefix` (String, 可选) - Pod名称前缀过滤
- 返回: `ResponseDto<List<String>>` - Pod名称列表

### ConfigMap 管理

#### 更新ConfigMap

- 方法: `POST /k8s/configmaps/{name}`
- 参数: `name` (String) - ConfigMap名称（必须以 `dida-runtime` 开头）
- 返回: `ResponseDto<ConfigMapDTO>`
- 约束: name不能为空，且必须以 `dida-runtime` 开头

## 使用方式

```bash
bash skills/dida-k8s-resource/scripts/api.sh <action> [params...]
```

**示例**：

```bash
# 查询所有Pod
bash skills/dida-k8s-resource/scripts/api.sh pods

# 按前缀过滤Pod
bash skills/dida-k8s-resource/scripts/api.sh pods dida-runtime
```

## 文件结构

```
dida-k8s-resource/
├── SKILL.md               # 本文档
├── reference/
│   ├── models.md          # 数据模型参考
│   └── api-guide.md       # API调用指南
└── scripts/
    └── api.sh             # API调用脚本
```

## 使用场景

- 查看运行中的Pod实例
- 按前缀筛选特定服务的Pod
- 更新dida-runtime的ConfigMap配置
