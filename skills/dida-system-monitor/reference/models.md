# 系统监控 - 数据模型参考

## 响应格式

直接返回字符串 `"success"`。

## 监控指标

该接口在服务端日志中输出以下 ForkJoinPool 指标：

| 指标 | 说明 |
|------|------|
| pool info | 线程池完整信息 |
| active threads | 活跃线程数 |
| queue size | 队列中的任务数 |
| pool size | 线程池大小 |

## 说明

- 监控数据输出到服务端日志，非API响应
- 用于排查线程池相关的性能问题
- 监控的是 `ForkJoinPool.commonPool()` 公共线程池
