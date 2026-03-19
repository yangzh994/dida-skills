# 增强流程管理 - 数据模型参考

## FlowInfoPlusDTO

增强流程信息数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 流程ID |
| name | String | 流程名称 |
| meta | String | 元数据（JSON格式的流程编排定义） |
| properties | String | 流程参数 |
| output | String | 流程输出 |
| status | Integer | 状态（0=已发布, 1=未发布） |
| type | Integer | 类型（0=有触发器, 1=无触发器） |
| delete | Integer | 删除标识 |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |
| createId | String | 创建人ID |
| createName | String | 创建人名称 |
| updateId | String | 更新人ID |
| updateName | String | 更新人名称 |
| uri | String | 流程URI |

### 请求示例 - 保存增强流程

```json
{
  "name": "数据处理流程",
  "meta": "{\"nodes\":[],\"edges\":[]}",
  "type": 1,
  "status": 1
}
```

## MessageDTO

调试运行消息对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| payload | String | 消息载荷 |
| variable | String | 变量信息 |
| header | String | 头部信息 |

### 请求示例 - 启动调试

```json
{
  "payload": "{\"orderId\": \"12345\"}",
  "variable": "",
  "header": ""
}
```

## FlowNodeResult

流程节点执行结果。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 节点ID |
| input | Object | 节点输入数据 |
| result | Object | 节点执行结果 |
| message | Message | 消息对象 |
| complete | boolean | 是否执行完成 |
| err | String | 错误信息 |
| startTime | Long | 开始时间戳 |
| endTime | Long | 结束时间戳 |
| subFlowNodeResults | List\<List\<FlowNodeResult\>\> | 子流程节点结果 |

### 响应示例 - 节点执行结果

```json
{
  "code": 200,
  "data": [
    {
      "id": "node_1",
      "input": {"key": "value"},
      "result": {"status": "ok"},
      "complete": true,
      "err": null,
      "startTime": 1706000000000,
      "endTime": 1706000001000,
      "subFlowNodeResults": []
    }
  ]
}
```

## PageDTO\<T\>

通用分页对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| page | Integer | 当前页码 |
| pageSize | Integer | 每页条数 |
| total | Long | 总记录数 |
| list | List\<T\> | 数据列表 |

## 导入导出文件格式

导出的JSON文件结构：

```json
{
  "type": "plus",
  "data": { FlowInfoPlusDTO对象 }
}
```

导入时需上传符合此格式的JSON文件，type必须为 `plus`。
