# 函数管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 函数列表 | GET | /function/list/{componentId}?title= | 按组件ID查询函数 |
| 按类型查询 | GET | /function/list/{componentId}/{type} | 按组件和类型查询 |
| 批量查询 | POST | /function/list/componentIds | 按多个组件ID批量查询 |
| 获取函数 | GET | /function/{functionId} | 获取函数详情 |
| 按code查询 | GET | /function/{componentId}/{code} | 按组件ID和code查询 |
| 保存函数 | POST | /function/save | 创建或更新函数 |
| 删除函数 | DELETE | /function/{functionId} | 删除函数 |
| 刷新输出 | GET | /function/refreshOutput/{componentId}/{code}/{accountId}/{flowId} | 刷新函数输出 |
| 获取输出 | GET | /function/output/{functionId}/{plusId} | 获取函数输出变量 |
| 导出函数 | GET | /function/export/{id} | 导出为JSON文件 |
| 导入函数 | POST | /function/import | 从JSON文件导入 |

---

## 1. 获取函数列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/function/list/10?title=查询"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| componentId | path | Long | 是 | 组件ID |
| title | query | String | 否 | 函数标题（模糊搜索，默认空） |

---

## 2. 按类型查询函数

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/function/list/10/1"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| componentId | path | Long | 是 | 组件ID |
| type | path | Integer | 是 | 函数类型 |

---

## 3. 批量查询函数

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '[10, 11, 12]' \
  "http://localhost:8080/function/list/componentIds"
```

---

## 4. 获取函数详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/function/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "title": "查询订单",
    "code": "queryOrder",
    "componentId": 10,
    "type": 1,
    "inputDefine": "[...]",
    "outputDefine": "[...]"
  }
}
```

---

## 5. 按组件ID和code查询

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/function/10/queryOrder"
```

---

## 6. 刷新函数输出

执行函数并获取最新的输出结构。

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/function/refreshOutput/10/queryOrder/1/100"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| componentId | path | Long | 是 | 组件ID |
| code | path | String | 是 | 函数编码 |
| accountId | path | Long | 是 | 账户ID |
| flowId | path | Long | 是 | 流程ID |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "output": {"orderId": 123, "status": "paid"}
  }
}
```

---

## 7. 获取函数输出变量

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/function/output/1/100"
```

---

## 8. 导出函数

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -o "function_1.json" \
  "http://localhost:8080/function/export/1"
```

### 导出文件格式

```json
{
  "type": "function",
  "data": { "id": 1, "title": "查询订单", "code": "queryOrder", ... }
}
```

---

## 9. 导入函数

### 请求

```bash
curl -s -H "Authorization: Bearer <token>" \
  -F "file=@function_1.json" \
  -F "componentId=10" \
  "http://localhost:8080/function/import"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| file | form | MultipartFile | 是 | JSON文件 |
| componentId | form | Long | 是 | 目标组件ID |

### 导入逻辑

- 文件 `type` 必须为 `function`
- 如果函数ID已存在且属于同一组件，则覆盖更新
- 如果函数ID已存在但属于不同组件，则创建新函数
- 如果函数ID不存在，则创建新函数

### 错误响应

```json
{"code": 500, "message": "文件为空，请上传有效的文件!", "data": null}
{"code": 500, "message": "导入类型不是函数!", "data": null}
```

---

## 调用流程

```
1. 查看组件下的函数 → GET /function/list/{componentId}
2. 获取函数详情 → GET /function/{functionId}
3. 在流程节点中配置函数
4. 刷新输出获取数据结构 → GET /function/refreshOutput/...
5. 导出备份 → GET /function/export/{id}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 404 | 函数不存在（导出时） |
| 500 | 服务器内部错误 |
