# 开发运行器 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 立即运行流程 | POST | /dev/flow/{flowId} | 以开发模式立即运行流程 |

---

## 1. 立即运行流程

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"orderId": 12345, "action": "sync"}' \
  "http://localhost:8080/dev/flow/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| flowId | path | Long | 是 | 流程ID |
| (body) | body | Map<String,Object> | 是 | 运行参数（键值对） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

### 说明

- 此接口用于开发调试阶段，立即触发流程执行
- 请求体为自由格式的JSON对象，作为流程的输入参数
- 返回值为空（异步执行），需通过日志接口查看执行结果

---

## 调用流程

```
1. 创建流程 → POST /flow
2. 配置流程节点
3. 开发调试 → POST /dev/flow/{flowId}（传入测试参数）
4. 查看执行日志 → GET /log/es/log/{flowId}
5. 确认无误后部署 → POST /flow/deploy/{flowId}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
