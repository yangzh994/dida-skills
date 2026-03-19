# 组件管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 按分组查询 | GET | /component/list/{group} | 按分组获取组件列表 |
| 按名称查询 | GET | /component/list?name= | 按名称搜索组件 |
| 获取组件 | GET | /component/{id} | 根据ID获取组件详情 |
| 保存组件 | POST | /component/save | 创建或更新组件 |
| 删除组件 | DELETE | /component/{id} | 删除组件 |

---

## 1. 按分组查询组件列表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/list/trigger"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| group | path | String | 是 | 组件分组：`trigger`（触发器）或 `action`（动作） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "HTTP触发器",
      "group": "trigger",
      "icon": "http-icon",
      "inputDefine": "[...]"
    }
  ]
}
```

---

## 2. 按名称搜索组件

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/list?name=HTTP"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | query | String | 否 | 组件名称（默认空字符串，返回全部） |

---

## 3. 获取组件详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "HTTP触发器",
    "group": "trigger",
    "icon": "http-icon",
    "inputDefine": "[{\"name\":\"url\",\"label\":\"请求地址\",\"type\":\"input\"}]",
    "outputDefine": "[{\"name\":\"body\",\"type\":\"object\"}]"
  }
}
```

---

## 4. 保存组件

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "name": "MySQL连接器",
    "group": "action",
    "inputDefine": "[{\"name\":\"host\",\"label\":\"主机\",\"type\":\"input\"}]"
  }' \
  "http://localhost:8080/component/save"
```

---

## 5. 删除组件

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X DELETE \
  "http://localhost:8080/component/1"
```

---

## 调用流程

```
1. 查看可用组件 → GET /component/list/trigger 或 /component/list/action
2. 获取组件详情 → GET /component/{id}
3. 在流程中使用组件（通过流程管理API）
4. 管理自定义组件 → POST /component/save
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
