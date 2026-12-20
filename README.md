# 智序宝

个人日程与协同活动规划智能体。浏览器访问的 Web 系统：个人待办 / 日程管理 + 多人协同活动规划 + AI 辅助规划。

## 技术栈

| 层 | 选型 |
| --- | --- |
| 后端 | Java 17 + SpringBoot 3 + MySQL 8 + Redis 会话（滑动过期） |
| Agent | Spring AI Alibaba 1.x（并入 backtend）+ DeepSeek V4.1 Flash 多模态（OpenAI 兼容） |
| 前端 | React 18 + Vite + TypeScript + Ant Design |
| 实时 | WebSocket + 轮询未读数兜底 |

## 目录

```
backtend/    SpringBoot 后端（含 Agent 模块）
frontend/    React 前端
docs/        设计与计划文档（superpowers）
```

## 文档索引

| 文档 | 内容 |
| --- | --- |
| [需求分析](./智序宝需求分析.md) | 角色、功能、页面清单、权限矩阵、业务规则、非功能与验收标准 |
| [接口文档](./智序宝接口文档.md) | 全部 REST 接口、请求/响应示例、WebSocket 事件、错误码 |
| [Agent 设计](./agent设计.md) | Spring AI Alibaba 编排、工具、记忆、模型接入与降级 |
| [前端开发文档](./智序宝前端开发文档.md) | 技术栈、路由页面、组件、状态、接口层、鉴权、UI 规范 |
| [数据库设计](./智序宝数据库设计.md) | MySQL 表结构、索引、ER、状态机、Redis 键 |
| [部署与运行说明](./智序宝部署与运行说明.md) | 环境要求、配置、启动顺序、Redis/MySQL、联调检查 |

## 快速开始

见 [部署与运行说明](./智序宝部署与运行说明.md)。
