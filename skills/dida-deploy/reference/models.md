# 流程部署管理 - 数据模型参考

## 部署接口

部署接口不需要请求体，通过路径参数指定流程ID。

### 部署请求

```
POST /flow/deploy/{flowId}
```

无请求体。

### 部署响应示例 - 成功

```json
{
  "code": 200,
  "message": "success",
  "data": ["流程部署成功"]
}
```

### 部署响应示例 - 失败

```json
{
  "code": 500,
  "message": "流程部署失败：流程不存在",
  "data": null
}
```

### 停止请求

```
POST /flow/undeploy/{flowId}
```

无请求体。

### 停止响应示例 - 成功

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

## 注意事项

- 部署前请确保流程配置完整且已保存
- 停止流程会立即中断正在执行的任务
- 部署返回的字符串列表可能包含警告信息
