# Plus函数管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 刷新输出 | POST | /plus/function/refreshOutput | 刷新Plus函数输出 |
| 环境配置 | POST | /plus/function/env/config/{id} | 更新环境配置 |
| Foreach迭代 | POST | /plus/function/foreach/iteration/output | Foreach迭代输出 |

---

## 1. 刷新函数输出

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "functionId": 1,
    "flowId": 10,
    "nodeId": "node_1"
  }' \
  "http://localhost:8080/plus/function/refreshOutput"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| functionId | body | Long | 是 | 函数ID |
| flowId | body | Long | 是 | 流程ID |
| nodeId | body | String | 否 | 节点ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "output": {"result": "处理完成", "count": 10},
    "outputSchema": {
      "type": "object",
      "properties": {
        "result": {"type": "string"},
        "count": {"type": "integer"}
      }
    }
  }
}
```

---

## 2. 更新环境配置

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/plus/function/env/config/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| id | path | Long | 是 | 环境ID |

---

## 3. Foreach迭代输出

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "functionId": 1,
    "flowId": 10,
    "iterationIndex": 0,
    "nodeId": "foreach_node_1"
  }' \
  "http://localhost:8080/plus/function/foreach/iteration/output"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| functionId | body | Long | 是 | 函数ID |
| flowId | body | Long | 是 | 流程ID |
| iterationIndex | body | Integer | 是 | 迭代索引 |
| nodeId | body | String | 否 | 节点ID |

---

## 调用流程

```
1. 在Plus流程中配置函数节点
2. 刷新输出获取数据结构 → POST /plus/function/refreshOutput
3. 配置环境 → POST /plus/function/env/config/{id}
4. Foreach节点获取迭代输出 → POST /plus/function/foreach/iteration/output
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
