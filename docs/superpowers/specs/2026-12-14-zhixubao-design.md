# 智序宝 · 设计记录（superpowers）

- 日期：2026-12-14
- 状态：设计阶段，待用户批准后进入实施计划
- 关联：[需求分析](../../../智序宝需求分析.md) · [接口文档](../../../智序宝接口文档.md) · [Agent 设计](../../../agent设计.md) · [前端开发](../../../智序宝前端开发文档.md) · [数据库设计](../../../智序宝数据库设计.md) · [部署运行](../../../智序宝部署与运行说明.md)

## 1. 意图与目标

把仓库里已有的三份文档（需求、接口、agent 设计）补全为可实施、可验收的完整规格，并新增前端、数据库、部署文档；随后按计划实现一个可运行的端到端系统。

## 2. 已确认的约束

- 后端：Java SpringBoot，开发数据库 MySQL。
- Agent：Java（Spring AI Alibaba，作为 `backtend` 模块）；模型 DeepSeek V4.1 Flash（OpenAI 兼容，多模态）；不再单独部署 Python 服务。
- 前端：无指定技术栈（定为 React + Vite + TypeScript + Ant Design）。
- 鉴权：Redis 会话 token + Spring 拦截器滑动过期（不使用 refresh token）。
- 管理员：需要基础后台页面。
- 实时：WebSocket 推送 + 轮询兜底（用户跳过该问题，按设计判断）。
- 先完成文档，用户确认后再实施。

## 3. 考虑过的方案

| 方案 | 内容 | 取舍 |
| --- | --- | --- |
| A（选定） | 文档三栈 + 核心闭环；MySQL/Redis/Spring Boot 3 + Spring AI Alibaba | 技术栈贴合文档，端到端可运行，后续可增量 |
| B | 文档三栈 + 全量（管理员、实时、多模态识图等） | 更完整，但工期与风险显著更高 |
| C | Node 单栈 + SQLite | 最快，但偏离文档技术栈 |

选定 **A**，并把「全量文档」（数据库、部署、接口示例）一并补齐；实现阶段按计划增量交付。

## 4. 架构

```
React (5173) ──REST/WS──▶ SpringBoot (8080)
                              ├─ Controller / Service ──▶ MySQL 8 + Redis
                              └─ Agent 模块（Spring AI Alibaba）──▶ DeepSeek
```

- Java 是唯一数据权威；Agent 作为进程内模块，通过工具直接调用 Spring Service 读取当前用户数据，返回结构化方案，由 Service 校验后落库。
- 实时：SpringBoot 通过 WebSocket 推送消息/活动事件；前端轮询未读数兜底。

## 5. 关键设计决定

| 决定 | 选择 | 理由 |
| --- | --- | --- |
| 数据库 | MySQL 8 | 用户要求，开发也用 MySQL |
| 缓存/鉴权 | Redis 会话 token + 拦截器滑动续期 | 用户要求：拦截器在访问时刷新时间，不使用 refresh token |
| Agent 取数 | 进程内工具直接调用 Spring Service | 无 HTTP 边界，权限与事务仍在 Service，不直连数据库 |
| Agent 框架 / 模型 | Spring AI Alibaba 1.x Graph（显式节点）+ DeepSeek V4.1 Flash（OpenAI 兼容） | 用户要求从 Python/LangGraph 迁移到 Spring AI Alibaba；后续要求流程可控 |
| Agent 编排 | Graph 显式节点 + 条件边 + 有界重试 | 流程可控，避免 ReactAgent 自由循环 |
| Agent 部署 | 并入 `backtend`，单进程 | 避免 Java 调 Python 的跨语言不便 |
| AI 入口 / 人机协作 | 单一 `POST /ai/chat`；`planDecision` 接受 / 拒绝（拒绝必填原因并重新规划） | 减少接口，Agent 自主决策；应用不经过模型，拒绝原因进入记忆 |
| 实时 | WebSocket | 最贴合「多人实时感知」 |
| 前端 | React + Vite + TS + AntD | 用户未指定，取主流方案 |
| 目录 | 保留 `backtend` 拼写 | 沿用现有仓库约定 |

## 6. 范围

**本期**：账号与鉴权、事项、协同活动、收件箱、会话、AI 规划、管理员接口与基础后台、WebSocket。

**后续**：地图/天气、日历订阅、向量记忆规模化、审计可视化、国际化。

## 7. 待提供

- MySQL 实例连接信息。
- DeepSeek V4.1 Flash（`deepseek-flash`），待提供 `DEEPSEEK_API_KEY`。
- Redis 启动（本机已装 3.2.100，需启动）。
- 管理员初始账号约定。
