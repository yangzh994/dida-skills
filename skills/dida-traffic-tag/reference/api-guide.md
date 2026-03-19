# 流量标签 & 流量版本管理 - API 调用指南

## 接口总览

### 流量标签 (TrafficTagApi)

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 获取合作伙伴ID | * | /traffic/tag/get/partner | 根据请求获取合作伙伴ID |

### 流量版本管理 (FunctionTrafficApi)

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 保存流量版本 | POST | /gray/traffic | 创建或更新流量版本 |
| 获取流量版本 | GET | /gray/traffic/{id} | 根据ID获取 |
| 按版本号查询 | GET | /gray/traffic/version/{versionCode} | 按版本号查询 |
| 按状态查询 | GET | /gray/traffic/status/{status} | 按状态查询列表 |
| 当前生效列表 | GET | /gray/traffic/effective | 获取当前生效版本 |
| 全部列表 | GET | /gray/traffic/list | 获取所有版本 |
| 分页查询 | GET | /gray/traffic/page | 分页查询版本 |
| 删除版本 | DELETE | /gray/traffic/{id} | 删除流量版本 |
| 可选项目 | GET | /gray/traffic/selectable-projects | 获取可添加的项目 |
| 切基 | POST | /gray/traffic/{id}/switch-base | 手动切换到基版 |
| 操作日志 | GET | /gray/traffic/{id}/logs | 获取操作日志 |

---

## 流量标签

### 获取合作伙伴ID

根据HTTP请求的Referer和请求内容，匹配流量规则并返回合作伙伴ID。

```bash
curl -s -H "Referer: http://example.com/api/v1/orders" \
  "http://localhost:8080/traffic/tag/get/partner?key=value"
```

### 返回

- 成功: 返回合作伙伴ID字符串（如 `"123"`）
- 无匹配: 返回空字符串 `""`

---

## 流量版本管理

### 1. 保存流量版本

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "versionCode": "v2.0-gray",
    "description": "订单模块灰度版本",
    "status": "draft",
    "grayFunctionIds": [1, 2]
  }' \
  "http://localhost:8080/gray/traffic"
```

### 2. 分页查询

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/traffic/page?status=active&keyword=v2&page=1&pageSize=10"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| status | query | String | 否 | 状态筛选 |
| keyword | query | String | 否 | 版本号关键字 |
| page | query | Integer | 否 | 页码（默认1） |
| pageSize | query | Integer | 否 | 每页条数（默认10） |

### 3. 切换到基版

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  "http://localhost:8080/gray/traffic/1/switch-base"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "success": true,
    "message": "切基成功"
  }
}
```

### 4. 获取操作日志

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/traffic/1/logs"
```

### 5. 获取可选项目

```bash
# 新建时
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/traffic/selectable-projects"

# 编辑时
curl -s -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/traffic/selectable-projects?trafficId=1"
```

---

## 调用流程

```
1. 创建灰度功能 → POST /gray/function
2. 创建流量版本 → POST /gray/traffic
3. 关联灰度功能和项目
4. 激活流量版本
5. 验证灰度效果
6. 切基 → POST /gray/traffic/{id}/switch-base
7. 查看操作日志 → GET /gray/traffic/{id}/logs
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
