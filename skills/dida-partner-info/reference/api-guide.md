# 合作伙伴信息 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 获取全部合作伙伴 | GET | /partner/info/all?name= | 获取合作伙伴信息列表 |

---

## 1. 获取全部合作伙伴信息

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/partner/info/all?name=腾讯"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| name | query | String | 否 | 合作伙伴名称（模糊搜索） |

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "合作伙伴A",
      "code": "partner_a",
      "status": "active"
    },
    {
      "id": 2,
      "name": "合作伙伴B",
      "code": "partner_b",
      "status": "active"
    }
  ]
}
```

### 说明

- 数据通过Feign远程调用获取（PartnerInfoService）
- 返回的是外部服务的合作伙伴数据

---

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误或远程服务不可用 |
