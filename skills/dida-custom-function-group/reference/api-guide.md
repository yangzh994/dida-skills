# 自定义函数分组管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 保存分组 | POST | /custom/function/group/save | 创建或更新分组 |
| 删除分组 | DELETE | /custom/function/group/{id} | 删除分组 |
| 获取分组 | GET | /custom/function/group/{id} | 根据ID获取分组 |
| 分组列表 | GET | /custom/function/group/list | 获取所有分组 |

---

## 1. 保存分组

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{"name":"数据转换函数","description":"用于数据格式转换的自定义函数","sort":1}' \
  "http://localhost:8080/custom/function/group/save"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | body | String | 是 | 分组名称 |
| description | body | String | 否 | 分组描述 |
| sort | body | Integer | 否 | 排序序号 |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "数据转换函数",
    "description": "用于数据格式转换的自定义函数",
    "sort": 1
  }
}
```

---

## 2. 删除分组

```bash
curl -s -H "Authorization: Bearer <token>" \
  -X DELETE \
  "http://localhost:8080/custom/function/group/1"
```

---

## 3. 获取分组详情

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/custom/function/group/1"
```

---

## 4. 获取所有分组列表

```bash
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/custom/function/group/list"
```

---

## 调用流程

```
1. 创建分组 → POST /custom/function/group/save
2. 在分组下创建自定义函数 → POST /custom/function/save（设置groupId）
3. 查看分组列表 → GET /custom/function/group/list
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
