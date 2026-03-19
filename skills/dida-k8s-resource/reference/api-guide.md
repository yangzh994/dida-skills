# K8s资源管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询Pod列表 | GET | /k8s/pods?prefix= | 按前缀查询Pod |
| 更新ConfigMap | POST | /k8s/configmaps/{name} | 更新ConfigMap |

---

## 1. 查询Pod列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/k8s/pods?prefix=dida-runtime"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| prefix | query | String | 否 | Pod名称前缀 |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    "dida-runtime-7b8f9c6d4-abc12",
    "dida-runtime-7b8f9c6d4-def34"
  ]
}
```

---

## 2. 更新ConfigMap

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/k8s/configmaps/dida-runtime-config"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | path | String | 是 | ConfigMap名称（必须以`dida-runtime`开头） |

### 参数校验规则

- `name` 不能为空
- `name` 必须以 `dida-runtime` 开头，否则返回业务异常

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "name": "dida-runtime-config",
    "data": {"key1": "value1"}
  }
}
```

### 错误响应

```json
{"code": 500, "message": "podName不能为空。", "data": null}
{"code": 500, "message": "podName名称必须以dida-runtime开头。", "data": null}
```

---

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误或参数校验失败 |
