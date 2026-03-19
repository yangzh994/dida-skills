# 组件分组管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 保存分组 | POST | /component/group/save | 创建或更新组件分组 |
| 删除分组 | DELETE | /component/group/{id} | 删除组件分组 |
| 获取分组 | GET | /component/group/{id} | 根据ID获取分组 |
| 分组列表 | GET | /component/group/list | 获取所有分组 |
| 按名称查询 | GET | /component/group/list/name?name= | 按名称搜索分组 |
| 分组聚合 | GET | /component/group/grouped | 获取分组后的所有组件 |

---

## 1. 保存组件分组

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"name":"HTTP组件","description":"HTTP相关的连接器组件","sort":1}' \
  "http://localhost:8080/component/group/save"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | body | String | 是 | 分组名称 |
| description | body | String | 否 | 分组描述 |
| sort | body | Integer | 否 | 排序序号 |
| id | body | Long | 否 | 分组ID（传入则更新） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "HTTP组件",
    "description": "HTTP相关的连接器组件",
    "sort": 1
  }
}
```

---

## 2. 删除组件分组

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X DELETE \
  "http://localhost:8080/component/group/1"
```

### 成功响应

```json
{"code": 200, "message": "success", "data": true}
```

---

## 3. 获取分组详情

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/group/1"
```

---

## 4. 获取所有分组列表

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/group/list"
```

---

## 5. 按名称搜索分组

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/group/list/name?name=HTTP"
```

---

## 6. 获取分组聚合视图

返回每个分组及其下属的组件列表。

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/component/group/grouped"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "HTTP组件",
      "components": [
        {"id": 10, "name": "HTTP请求"},
        {"id": 11, "name": "HTTP监听"}
      ]
    }
  ]
}
```

---

## 调用流程

```
1. 创建分组 → POST /component/group/save
2. 在分组下创建组件 → POST /component/save（设置groupId）
3. 查看分组聚合视图 → GET /component/group/grouped
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
