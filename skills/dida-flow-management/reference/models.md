# 流程管理 - 数据模型参考

## FlowInfoDTO

流程信息数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 流程ID |
| name | String | 流程名称 |
| projectId | Long | 所属项目ID |
| meta | String | 元数据（JSON格式的流程定义） |
| viewMeta | String | 预览元数据 |
| status | Integer | 状态 |
| version | String | 版本号 |
| delete | Integer | 删除标识 |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |
| createId | String | 创建人ID |
| createName | String | 创建人名称 |
| updateId | String | 更新人ID |
| updateName | String | 更新人名称 |
| uri | String | 流程URI |

### 请求示例 - 保存流程

```json
{
  "name": "订单同步流程",
  "projectId": 1,
  "meta": "{\"nodes\":[],\"edges\":[]}",
  "status": 0
}
```

## TemplateDTO

模板创建流程的请求对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| projectId | Long | 目标项目ID |
| sourceFunctionId | Long | 源函数ID |
| targetFunctionId | List\<Long\> | 目标函数ID列表 |

### 请求示例

```json
{
  "projectId": 1,
  "sourceFunctionId": 100,
  "targetFunctionId": [200, 201]
}
```

## CopyProjectDTO

拷贝流程的请求对象。

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| flowId | Long | 是 | 源流程ID |
| projectId | Long | 是 | 目标项目ID |

### 请求示例

```json
{
  "flowId": 10,
  "projectId": 2
}
```

## FlowHttpRouteDTO

流程HTTP路由信息。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 路由ID |
| flowId | Long | 流程ID |
| uri | String | 路由URI |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |

## 导入导出文件格式

导出的JSON文件结构：

```json
{
  "type": "dida",
  "data": { FlowInfoDTO对象 }
}
```

导入时需上传符合此格式的JSON文件，type必须为 `dida`。
