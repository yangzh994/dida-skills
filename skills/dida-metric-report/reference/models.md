# 指标报表 - 数据模型参考

## 响应格式

### 响应示例

```json
{
  "code": 200,
  "data": "报表页面URL或嵌入信息"
}
```

## 说明

- 报表数据来源于 Quick BI
- 返回的是报表页面的访问信息
- pageId 由服务端配置 `quick.bi.pageId` 决定
