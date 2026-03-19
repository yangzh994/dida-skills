# 自定义函数管理 - 数据模型参考

## CustomFunctionDTO

自定义函数数据传输对象。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 函数ID |
| value | String | 函数值（唯一标识） |
| label | String | 函数显示名称 |
| tooltip | String | 提示信息 |
| groupId | Long | 所属分组ID |
| scriptType | String | 脚本类型 |
| script | String | 脚本内容 |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |
| status | Integer | 状态（发布/未发布） |
| delete | Integer | 删除标识 |

### 请求示例 - 保存自定义函数

```json
{
  "value": "format_date",
  "label": "日期格式化",
  "tooltip": "将日期转换为指定格式",
  "groupId": 1,
  "scriptType": "qlexpress",
  "script": "import java.text.SimpleDateFormat; ..."
}
```

## CustomFunctionGroupDTO

自定义函数分组。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Long | 分组ID |
| name | String | 分组名称 |
| createTime | Date | 创建时间 |
| updateTime | Date | 更新时间 |
| delete | Integer | 删除标识 |

### 请求示例 - 保存分组

```json
{
  "name": "字符串处理函数"
}
```

## CustomFunctionVO

已发布函数展示对象（含子函数）。

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 函数ID |
| value | String | 函数值 |
| label | String | 显示名称 |
| toolTip | String | 提示信息 |
| icon | String | 图标URL |
| children | List\<ChildFunctionVO\> | 子函数列表 |

### ChildFunctionVO

| 字段 | 类型 | 说明 |
|------|------|------|
| id | String | 子函数ID |
| value | String | 子函数值 |
| label | String | 显示名称 |
| toolTip | String | 提示信息 |

### 响应示例 - 已发布函数列表

```json
{
  "code": 200,
  "data": [
    {
      "id": "1",
      "value": "string_utils",
      "label": "字符串工具",
      "toolTip": "字符串处理相关函数",
      "icon": "https://example.com/icon.png",
      "children": [
        {
          "id": "101",
          "value": "format_date",
          "label": "日期格式化",
          "toolTip": "将日期转换为指定格式"
        }
      ]
    }
  ]
}
```
