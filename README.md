# 嘀嗒 iPaaS Skills

嘀嗒（Dida）iPaaS 平台的 AI 技能合集，为 QClaw/OpenClaw 等 AI 编码工具提供嘀嗒平台 REST API 的结构化知识。

## 技能列表

| 技能 | 说明 | 基础路径 |
|------|------|----------|
| dida-project-management | 项目管理 | /project |
| dida-flow-management | 流程管理（CRUD、部署、导入导出） | /flow |
| dida-flow-plus-management | Plus流程管理（高级流程） | /plus/flow/route |
| dida-flow-plus-dev | Plus流程开发调试 | /plus/flow/route/dev |
| dida-flow-route | 流程路由查询 | /flow/route |
| dida-deploy | 流程部署管理 | /flow |
| dida-component-management | 组件管理 | /component |
| dida-component-group | 组件分组管理 | /component/group |
| dida-account-management | 账户管理 | /account |
| dida-function-management | 函数管理（CRUD、导入导出） | /function |
| dida-plus-function | Plus函数管理 | /plus/function |
| dida-custom-function-management | 自定义函数管理 | /custom/function |
| dida-custom-function-group | 自定义函数分组管理 | /custom/function/group |
| dida-gray-release | 灰度发布管理 | /gray/function |
| dida-traffic-tag | 流量标签与版本管理 | /traffic/tag, /gray/traffic |
| dida-log-management | 日志管理（ES日志、触发器日志） | /log |
| dida-ai-assistant | AI助手（QL表达式生成、聊天） | /ai |
| dida-express-debug | 表达式调试 | /express |
| dida-dev-runner | 开发运行器 | /dev |
| dida-k8s-resource | K8s资源管理 | /k8s |
| dida-sso-auth | SSO认证 | /monitor/sso |
| dida-metric-report | 指标报表 | /metric |
| dida-partner-info | 合作伙伴信息 | /partner/info |
| dida-start-event | 启动事件触发 | /event |
| dida-system-monitor | 系统监控（线程池） | /fork |

## 每个技能的文件结构

```
skills/<skill-name>/
├── SKILL.md               # 技能文档（API接口说明 + 元数据）
├── reference/
│   ├── models.md          # 数据模型参考（DTO字段、JSON示例）
│   └── api-guide.md       # API调用指南（curl示例、参数校验、错误处理）
└── scripts/
    └── api.sh             # 可执行的API调用脚本
```

## 快速使用

### 环境变量

```bash
export DIDA_BASE_URL="http://localhost:8080"   # 嘀嗒服务地址
export DIDA_TOKEN="your-auth-token"            # 认证Token
```

### 调用示例

```bash
# 获取项目列表
bash skills/dida-project-management/scripts/api.sh list "我的项目"

# 获取流程详情
bash skills/dida-flow-management/scripts/api.sh get 1

# 部署流程
bash skills/dida-deploy/scripts/api.sh deploy 1

# 查看任意技能的帮助
bash skills/<skill-name>/scripts/api.sh help
```

## 兼容性

- QClaw (https://qclaw.qq.com/)
- OpenClaw
- Claude Code
- 其他支持 OpenClaw 技能格式的 AI 编码工具

## 许可证

MIT License
