# 灰度发布管理 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 保存灰度功能 | POST | /gray/function | 创建或更新灰度功能 |
| 获取灰度功能 | GET | /gray/function/{id} | 根据ID获取 |
| 按功能ID查询 | GET | /gray/function/function/{functionId} | 按关联功能查询 |
| 按功能和基版查询 | GET | /gray/function/function/{functionId}/base/{baseFlag} | 按功能ID和基版标识查询 |
| 按PlusID查询 | GET | /gray/function/plus/{plusId} | 按Plus ID查询 |
| 按基版查询 | GET | /gray/function/base/{baseFlag} | 按基版标识查询列表 |
| 可选列表 | GET | /gray/function/selectable?trafficId= | 获取可选灰度功能 |
| 删除灰度功能 | DELETE | /gray/function/{id} | 删除灰度功能 |

---

## 1. 保存灰度功能

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -X POST \
  -d '{
    "functionId": 100,
    "name": "订单查询-灰度版",
    "baseFlag": false,
    "plusId": 50
  }' \
  "http://localhost:8080/gray/function"
```

---

## 2. 获取灰度功能详情

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/function/1"
```

### 成功响应

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "functionId": 100,
    "name": "订单查询-灰度版",
    "baseFlag": false,
    "plusId": 50
  }
}
```

---

## 3. 按关联功能ID查询

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/function/function/100"
```

---

## 4. 按功能ID和基版标识查询

### 请求

```bash
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/function/function/100/base/true"
```

### 参数

| 参数 | 位置 | 类型 | 必填 | 说明 |
|------|------|------|------|------|
| functionId | path | Long | 是 | 关联功能ID |
| baseFlag | path | Boolean | 是 | 是否基版（true/false） |

---

## 5. 获取可选灰度功能列表

用于创建FunctionTraffic时选择灰度功能。返回未切基且未被其他灰度版本关联的功能。

### 请求

```bash
# 新建时
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/function/selectable"

# 编辑时（排除当前配置已关联的）
curl -s -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  "http://localhost:8080/gray/function/selectable?trafficId=1"
```

---

## 调用流程

```
1. 创建灰度功能 → POST /gray/function
2. 创建流量版本 → POST /gray/traffic（见dida-traffic-tag）
3. 关联灰度功能到流量版本
4. 验证灰度效果
5. 切基 → POST /gray/traffic/{id}/switch-base
6. 清理旧灰度功能 → DELETE /gray/function/{id}
```

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
