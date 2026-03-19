# K8s资源管理 - 数据模型参考

## ConfigMapDTO

Kubernetes ConfigMap数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| name | String | ConfigMap名称 |
| namespace | String | 命名空间 |
| labels | Map\<String, String\> | 标签 |
| annotations | Map\<String, String\> | 注解 |
| resourceVersion | String | 资源版本 |
| uid | String | 唯一标识 |
| data | Map\<String, String\> | 配置数据 |
| binaryData | Map\<String, String\> | 二进制配置数据 |

### 响应示例 - Pod列表

```json
{
  "code": 200,
  "data": [
    "dida-runtime-7b8f9c6d4-abc12",
    "dida-runtime-7b8f9c6d4-def34",
    "dida-runtime-7b8f9c6d4-ghi56"
  ]
}
```

### 响应示例 - 更新ConfigMap

```json
{
  "code": 200,
  "data": {
    "name": "dida-runtime-config",
    "namespace": "default",
    "labels": {"app": "dida-runtime"},
    "resourceVersion": "12345",
    "data": {
      "application.yml": "server:\n  port: 8080"
    }
  }
}
```

## 约束说明

- 更新ConfigMap时，`name` 参数必须以 `dida-runtime` 开头
- `name` 参数不能为空
