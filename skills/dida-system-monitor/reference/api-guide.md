# 系统监控 - API 调用指南

## 接口总览

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| ForkJoinPool信息 | * | /fork/pool/info | 获取ForkJoinPool线程池状态 |

---

## 1. 获取ForkJoinPool信息

### 请求

```bash
curl -s "http://localhost:8080/fork/pool/info"
```

### 成功响应

```
success
```

### 说明

- 返回纯文本 `success`
- 详细的线程池信息通过服务端日志输出
- 日志包含以下信息：
  - 线程池基本信息（toString）
  - 活跃线程数（activeThreadCount）
  - 队列任务数（queuedTaskCount）
  - 线程池大小（poolSize）

### 使用场景

- 监控系统ForkJoinPool的运行状态
- 排查线程池相关的性能问题
- 检查是否存在任务积压

---

## 通用错误码

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 500 | 服务器内部错误 |
