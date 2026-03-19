# 灰度发布管理 - 数据模型参考

## FunctionGrayDTO

灰度功能数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 主键ID |
| functionId | Long | 关联组件功能ID |
| componentId | Long | 关联组件ID |
| componentName | String | 组件名称（展示用） |
| functionName | String | 功能名称（展示用） |
| fCode | String | 功能代码（JSON字段名为fCode） |
| inputDefine | String | 输入参数信息 |
| uri | String | URI |
| config | String | 配置（JSON格式） |
| mode | Integer | 模式 |
| plusId | Long | 关联ID |
| baseFlag | Boolean | 是否基版（false=否, true=是） |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |

### 请求示例 - 保存灰度功能

```json
{
  "functionId": 100,
  "componentId": 10,
  "fCode": "function code here",
  "inputDefine": "[{\"name\":\"param1\",\"type\":\"string\"}]",
  "baseFlag": false
}
```

## FunctionTrafficDTO

功能流量版本数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 主键ID |
| versionCode | String | 版本号 |
| versionFunctions | List\<Long\> | 版本组件ID列表 |
| relatedProjects | List\<Long\> | 关联项目ID列表 |
| effectiveTime | Date | 生效时间 (yyyy-MM-dd HH:mm:ss) |
| endTime | Date | 结束时间 (yyyy-MM-dd HH:mm:ss) |
| status | String | 状态（生效/失效/未开始） |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |
| createId | String | 创建人ID |
| updateId | String | 修改人ID |

### 请求示例 - 保存流量版本

```json
{
  "versionCode": "v2.0",
  "versionFunctions": [1, 2, 3],
  "relatedProjects": [10, 20],
  "effectiveTime": "2026-03-01 00:00:00",
  "endTime": "2026-04-01 00:00:00",
  "status": "未开始"
}
```

## SwitchBaseResultDTO

切基操作结果。

| 字段 | 类型 | 说明 |
|------|------|------|
| success | Boolean | 是否成功 |
| message | String | 提示信息 |
| processedCount | Integer | 成功处理的Function数量 |
| skippedCount | Integer | 跳过的Function数量 |
| details | List\<String\> | 详细信息列表 |

### 响应示例

```json
{
  "code": 200,
  "data": {
    "success": true,
    "message": "切基完成",
    "processedCount": 3,
    "skippedCount": 1,
    "details": ["Function 1 已切基", "Function 2 已切基"]
  }
}
```

## FunctionTrafficLogDTO

流量版本变更日志。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 日志ID |
| trafficId | Long | 关联流量版本ID |
| versionCode | String | 版本号 |
| operationType | String | 操作类型（CREATE/UPDATE/DELETE） |
| beforeData | String | 变更前数据（JSON格式） |
| afterData | String | 变更后数据（JSON格式） |
| changeFields | String | 变更字段列表（JSON格式） |
| operatorId | String | 操作人ID |
| operatorName | String | 操作人姓名 |
| operationTime | Date | 操作时间 (yyyy-MM-dd HH:mm:ss) |
| remark | String | 备注 |
