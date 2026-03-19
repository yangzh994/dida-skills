# 流程部署管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 部署流程 | POST | /flow/deploy/{flowId} | 部署指定流程 |
| 停止流程 | POST | /flow/undeploy/{flowId} | 停止指定流程 |

---

## 1. 部署流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/flow/deploy/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | path | Long | 是 | 流程ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": ["流程部署成功"]
}
```

### 错误响应

```json
{"code": 500, "message": "流程部署失败：流程不存在", "data": null}
{"code": 500, "message": "流程部署失败：流程配置不完整", "data": null}
```

---

## 2. 停止流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/flow/undeploy/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

---

## 注意事项

- 部署前确保流程配置完整且已保存
- 停止流程会立即中断正在执行的任务
- 部署返回的字符串列表可能包含警告信息
- 此接口与 `/flow` 路径下的 FlowInfoApi 共享基础路径

## 调用流程

```
1. 创建并配置流程 → POST /flow
2. 部署流程 → POST /flow/deploy/{flowId}
3. 验证流程运行
4. 需要时停止 → POST /flow/undeploy/{flowId}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
