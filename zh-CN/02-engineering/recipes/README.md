# AI 系统设计实战案例

这是一个为期 30 天的连载系列，**英文版已发布 18/30，简体中文版已译至第 17 篇**。在 12 月 30 日之前每天都会新增一篇，此后本手册也会持续更新。

每个案例都是一道真实的系统设计面试题，统一采用[七步答题法](../seven-step-answer.md)展开解答，并配有一个将这七个步骤实现为代码的[可运行示例程序](../../../apps/README.md)。

所有已发布的案例均包含完整详解。

<a id="part-1-knowledge-systems"></a>
## 第一部分：知识系统

让用户能够直接向自己的业务数据提问。

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 01 | [为 8,000 名现场维修技师设计一款 AI 助手](1-knowledge-systems/01-answer-framework/README.md) | [📖 阅读正文](1-knowledge-systems/01-answer-framework/README.md) | [▶ 运行示例](../../../apps/01-answer-framework/README.md) |
| 02 | [为银行 1,000 万份文档设计带权限控制的搜索与问答系统](1-knowledge-systems/02-enterprise-search-permissions/README.md) | [📖 阅读正文](1-knowledge-systems/02-enterprise-search-permissions/README.md) | [▶ 运行示例](../../../apps/02-enterprise-search-permissions/README.md) |
| 03 | [为电信运营商设计一款可发放账单抵扣额度的客服助手](1-knowledge-systems/03-support-assistant-credits/README.md) | [📖 阅读正文](1-knowledge-systems/03-support-assistant-credits/README.md) | [▶ 运行示例](../../../apps/03-support-assistant-credits/README.md) |
| 04 | [为每天 20 万份理赔单据设计信息提取与审核流水线](1-knowledge-systems/04-document-extraction-review/README.md) | [📖 阅读正文](1-knowledge-systems/04-document-extraction-review/README.md) | [▶ 运行示例](../../../apps/04-document-extraction-review/README.md) |
| 05 | [为零售企业设计一套在 Slack 中通过自然语言查询销售数据的系统（Text-to-SQL）](1-knowledge-systems/05-text-to-sql/README.md) | [📖 阅读正文](1-knowledge-systems/05-text-to-sql/README.md) | [▶ 运行示例](../../../apps/05-text-to-sql/README.md) |
| 06 | [设计一套绝不会引用已删除文档的 RAG 数据接入与索引更新机制](1-knowledge-systems/06-index-freshness/README.md) | [📖 阅读正文](1-knowledge-systems/06-index-freshness/README.md) | [▶ 运行示例](../../../apps/06-index-freshness/README.md) |

<a id="part-2-agents"></a>
## 第二部分：智能体

沙箱隔离、权限控制、状态持久化，以及谁来审批哪些操作。

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 07 | [设计一个自动修复持续集成（CI）报错的编程智能体](2-agents/07-coding-agent-ci/README.md) | [📖 阅读正文](2-agents/07-coding-agent-ci/README.md) | [▶ 运行示例](../../../apps/07-coding-agent-ci/README.md) |
| 08 | [在 AI 智能体与 5,000 个内部服务之间设计统一的工具网关](2-agents/08-tool-gateway/README.md) | [📖 阅读正文](2-agents/08-tool-gateway/README.md) | [▶ 运行示例](../../../apps/08-tool-gateway/README.md) |
| 09 | [设计一个自动核对发票与采购订单的持久化智能体工作流](2-agents/09-durable-agent-workflows/README.md) | [📖 阅读正文](2-agents/09-durable-agent-workflows/README.md) | [▶ 运行示例](../../../apps/09-durable-agent-workflows/README.md) |
| 10 | [为 3,000 名销售代表使用的 AI 销售助手设计记忆系统](2-agents/10-agent-memory/README.md) | [📖 阅读正文](2-agents/10-agent-memory/README.md) | [▶ 运行示例](../../../apps/10-agent-memory/README.md) |
| 11 | [设计一个能在 20 分钟内产出带出处简报的多智能体研究助手](2-agents/11-multi-agent-research/README.md) | [📖 阅读正文](2-agents/11-multi-agent-research/README.md) | [▶ 运行示例](../../../apps/11-multi-agent-research/README.md) |
| 12 | [为最高可发起 5,000 美元退款的 AI 智能体设计审批与撤销机制](2-agents/12-refund-approvals-undo/README.md) | [📖 阅读正文](2-agents/12-refund-approvals-undo/README.md) | [▶ 运行示例](../../../apps/12-refund-approvals-undo/README.md) |

<a id="part-3-serving-latency-and-cost"></a>
## 第三部分：模型服务、延迟与成本

统一网关、GPU 算力规划、语音交互延迟，以及每月的云端账单。

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 13 | [为 40 个团队设计对接 3 家模型供应商的统一大模型网关](3-serving-and-cost/13-llm-gateway/README.md) | [📖 阅读正文](3-serving-and-cost/13-llm-gateway/README.md) | [▶ 运行示例](../../../apps/13-llm-gateway/README.md) |
| 14 | [部署开源权重模型以支撑每秒 2,000 次请求：需要多少张 GPU？](3-serving-and-cost/14-gpu-fleet-sizing/README.md) | [📖 阅读正文](3-serving-and-cost/14-gpu-fleet-sizing/README.md) | [▶ 运行示例](../../../apps/14-gpu-fleet-sizing/README.md) |
| 15 | [为诊所设计一个 800 毫秒内响应的电话智能体](3-serving-and-cost/15-voice-agent-latency/README.md) | [📖 阅读正文](3-serving-and-cost/15-voice-agent-latency/README.md) | [▶ 运行示例](../../../apps/15-voice-agent-latency/README.md) |
| 16 | [在不降低输出质量的前提下，将每月 40 万美元的模型 API 账单砍半](3-serving-and-cost/16-halving-the-bill/README.md) | [📖 阅读正文](3-serving-and-cost/16-halving-the-bill/README.md) | [▶ 运行示例](../../../apps/16-halving-the-bill/README.md) |
| 17 | [在一周内完成 5 亿条商品信息的分类与改写](3-serving-and-cost/17-batch-pipeline/README.md) | [📖 阅读正文](3-serving-and-cost/17-batch-pipeline/README.md) | [▶ 运行示例](../../../apps/17-batch-pipeline/README.md) |
| 18 | [为 SaaS 产品接入 AI 功能，同时杜绝 1 万家客户之间的跨租户数据泄露](../../../02-engineering/recipes/3-serving-and-cost/18-multi-tenant-isolation/README.md) | [📖 英文原文](../../../02-engineering/recipes/3-serving-and-cost/18-multi-tenant-isolation/README.md) | [▶ 运行示例](../../../apps/18-multi-tenant-isolation/README.md) |

<a id="part-4-evals-safety-and-governance"></a>
## 第四部分：效果评估、安全与治理

证明系统真的好用，同时防止它闯祸。

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 19 | 为每天都要迭代提示词的团队设计一套效果评估系统 | 📅 12 月 19 日发布 | 12 月 19 日 |
| 20 | 助手上周变差了：如何拿出证据并查出根因？ | 📅 12 月 20 日发布 | 12 月 20 日 |
| 21 | 为会收到攻击者来信的邮件助手设计安全防护 | 📅 12 月 21 日发布 | 12 月 21 日 |
| 22 | 根据医患对话安全起草门诊病历 | 📅 12 月 22 日发布 | 12 月 22 日 |
| 23 | 决定哪些由 AI 生成的安全补丁必须经过人工审核 | 📅 12 月 23 日发布 | 12 月 23 日 |
| 24 | 将 300 条提示词与 200 万用户平滑迁移到新模型 | 📅 12 月 24 日发布 | 12 月 24 日 |

<a id="part-5-in-the-field"></a>
## 第五部分：一线实战场景

模糊的需求、历史遗留系统，以及通往全面投产的必经之路。

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 25 | “我们想上 AI”：如何在一小时内界定银行反欺诈项目的范围？ | 📅 12 月 25 日发布 | 12 月 25 日 |
| 26 | 将 AI 接入一套已有 25 年历史、没有任何 API 的老旧 ERP 系统 | 📅 12 月 26 日发布 | 12 月 26 日 |
| 27 | 用大模型设计面向 1 亿条岗位的人岗匹配排序系统 | 📅 12 月 27 日发布 | 12 月 27 日 |
| 28 | 按企业内部规范审阅合同：该用提示词、RAG 还是微调？ | 📅 12 月 28 日发布 | 12 月 28 日 |
| 29 | 如何将一个 AI 试点项目从 20 名用户推广到覆盖 6 个国家的 8,000 名用户？ | 📅 12 月 29 日发布 | 12 月 29 日 |
| 30 | 为保险公司设计一个理赔处理 AI 智能体 | 📅 12 月 30 日发布 | 12 月 30 日 |
