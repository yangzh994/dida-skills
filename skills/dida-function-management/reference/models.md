# 函数管理 - 数据模型参考

## FunctionDTO

函数数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 函数ID |
| componentId | Long | 所属组件ID |
| title | String | 函数名称 |
| type | int | 函数类型 |
| code | String | 函数编码 |
| fCode | String | 函数代码（JSON字段名为fCode） |
| inputDefine | String | 输入配置定义（JSON格式） |
| dynamicOutput | String | 动态输出配置 |
| output | String | 输出配置 |
| dataForEach | String | 数据循环配置 |
| delete | int | 删除标识 |
| uri | String | URI |
| config | String | 配置（JSON格式，含HTTP配置等） |
| mode | Integer | 模式 |
| plusId | Long | Plus关联ID |
| createTime | Date | 创建时间 (yyyy-MM-dd HH:mm:ss) |
| updateTime | Date | 更新时间 (yyyy-MM-dd HH:mm:ss) |

### 请求示例 - 保存函数

```json
{
  "componentId": 10,
  "title": "查询订单",
  "code": "query_order",
  "type": 1,
  "inputDefine": "[{\"name\":\"orderId\",\"type\":\"string\",\"label\":\"订单ID\"}]"
}
```

## RefreshFunctionOutputDTO

函数输出刷新结果。

| 字段 | 类型 | 说明 |
|------|------|------|
| output | String | 输出参数（JSON格式） |

## PlusFunctionOutputRefreshDTO

Plus函数输出刷新请求。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 当前组件ID |
| type | PlusFunctionEnum | 函数类型 |
| outputList | List\<PlusFunctionOutputDTO\> | 上游输出列表 |
| params | String | 自定义参数 |

## PlusFunctionOutputDTO

Plus函数输出对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 输出ID |
| output | List\<OutPut\> | 输出列表 |

## OutPut

输出字段定义。

| 字段 | 类型 | 说明 |
|------|------|------|
| key | String | 字段键名 |
| value | String | 字段值 |
| type | String | 字段类型 |
| viewType | String | 展示类型 |
| example | Object | 示例值 |
| childOutput | List\<OutPut\> | 子输出字段 |

## ForeachIterationDTO

Foreach迭代请求。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 迭代ID |
| value | String | 迭代值 |
| output | List\<OutPut\> | 输出列表 |

## 导入导出文件格式

导出的JSON文件结构：

```json
{
  "type": "function",
  "data": { FunctionDTO对象 }
}
```

导入时需上传符合此格式的JSON文件，type必须为 `function`。
