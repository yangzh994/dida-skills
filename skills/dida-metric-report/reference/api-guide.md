# 指标报表 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 获取报表 | GET | /metric/report | 获取Quick BI报表页面ID |

---

## 1. 获取报表

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/metric/report"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": "https://bi.example.com/report/page_id_xxx"
}
```

### 说明

- 返回Quick BI报表的访问地址或页面ID
- `pageId` 通过配置文件 `quick.bi.pageId` 配置
- 前端可使用返回的地址嵌入报表iframe

---

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
