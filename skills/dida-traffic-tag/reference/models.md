# 流量标签 - 数据模型参考

## 请求说明

该接口通过以下信息识别合作伙伴：

| 来源 | 说明 |
|------|------|
| Referer Header | HTTP请求的来源URI |
| Query String | URL查询参数 |
| Request Body | 请求体内容 |
| Request Headers | 请求头信息 |

## 响应格式

直接返回字符串（非JSON包装）：

- 成功: 合作伙伴ID字符串，如 `"123"`
- 未找到: 空字符串 `""`

### 示例

```
请求: GET /traffic/tag/get/partner
Referer: https://example.com/api/orders

响应: "456"
```
