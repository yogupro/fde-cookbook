> [English](../README.md) | 简体中文 · [下载手册 PDF](FDE实战手册.pdf) · [A4 封面](FDE实战手册-A4封面.pdf)

# 🧑‍🍳 FDE 实战手册（The FDE Cookbook）

**如何成为顶尖 1% 的前线部署工程师（Forward Deployed Engineer，简称 FDE）：30 个 AI 系统设计实战案例，每个案例都附带可直接运行的示例程序，外加写代码学不到的客户沟通与推进能力。**

[![星标数](https://img.shields.io/github/stars/priyankavergadia/fde-cookbook?style=for-the-badge&logo=github&color=D54852&label=%E6%98%9F%E6%A0%87)](https://github.com/priyankavergadia/fde-cookbook/stargazers)
![12月每日更新一个新案例](https://img.shields.io/badge/12%E6%9C%88-%E6%AF%8F%E5%A4%A9%E6%9B%B4%E6%96%B0%E4%B8%80%E4%B8%AA%E6%A1%88%E4%BE%8B-4FB8BF?style=for-the-badge)
![示例程序无需 API 密钥即可运行](https://img.shields.io/badge/%E7%A4%BA%E4%BE%8B%E7%A8%8B%E5%BA%8F-%E6%97%A0%E9%9C%80_API_%E5%AF%86%E9%92%A5-4FB8BF?style=for-the-badge)

**[FDE 到底是什么？](01-what-is-an-fde/README.md)** · **[实战案例](#实战案例)** · **[运行示例程序](#运行第一个示例程序)** · **[软实力](03-soft-skills/README.md)** · **[面试准备](04-interview-prep/README.md)** · **[成长路线图](05-roadmap/README.md)**

⭐ **给仓库点个 Star**，方便后续新案例上线时随时回来查阅。

## 👋 为什么值得听我讲这些

我是 **Priyanka Vergadia**。我曾为 GitHub Copilot 从零搭建以业务结果为导向的前线部署工程团队；在科技行业近 15 年里，我先后在 Google 和 Microsoft 带领面向客户的工程与技术团队。这本手册里的所有内容，都源自这些真实的一线经历。

**关注我的更多动态：** [Substack](https://priyankavergadia.substack.com) · [LinkedIn](https://www.linkedin.com/in/pvergadia/) · [Instagram](https://www.instagram.com/pvergadia) · [X](https://x.com/pvergadia) · [thecloudgirl.dev](https://thecloudgirl.dev)

<!-- status:start -->
> 📅 **30 天连载系列：12 月 1 日至 30 日，每天发布一个新案例与配套示例程序。** 英文版已发布 18/30，简体中文版已译至第 17 篇。后续还会持续更新这本手册，欢迎先点 ⭐ 收藏并常回来看看。
<!-- status:end -->

![顶尖 1% FDE 的能力结构：工程能力只是露在水面上的冰山一角，水面之下是五项关键软实力](assets/top-1-percent-fde-iceberg.png)

## 从这里开始

| | |
|---|---|
| 🤔 [**FDE 到底是个什么岗位？**](01-what-is-an-fde/README.md) | 岗位定位，以及为什么光靠工程技术还不够 |
| 🛠️ [**上篇：工程能力**](02-engineering/README.md) | 七步答题法，以及为期 30 天的实战案例连载 |
| 🤝 [**下篇：软实力**](03-soft-skills/README.md) | 五大核心能力、CRAZY 方法与可直接套用的模板 |
| 🎯 [**面试准备**](04-interview-prep/README.md) | 五轮核心面试解析与四周备考计划 |
| 🗺️ [**成长路线图**](05-roadmap/README.md) | 无论你现在是什么背景，这份 90 天成长计划都适用 |

## 运行第一个示例程序

无需 API Key，也无需额外安装依赖，只要有 Python 3.9 及以上版本即可运行（在仓库根目录执行）：

```bash
cd apps/01-answer-framework
```

```bash
python3 app.py
```

## 实战案例

每个案例都对应一道真实的面试题，按统一的七个步骤给出完整解答，并配套一个将这七个步骤写成代码的示例程序。所有已发布的案例均包含完整详解。

<!-- recipes:start -->
### 第一部分：知识系统

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 01 | [为 8,000 名现场维修技师设计一款 AI 助手](02-engineering/recipes/1-knowledge-systems/01-answer-framework/README.md) | [📖 阅读正文](02-engineering/recipes/1-knowledge-systems/01-answer-framework/README.md) | [▶ 运行示例](../apps/01-answer-framework/README.md) |
| 02 | [为银行 1,000 万份文档设计带权限控制的搜索与问答系统](02-engineering/recipes/1-knowledge-systems/02-enterprise-search-permissions/README.md) | [📖 阅读正文](02-engineering/recipes/1-knowledge-systems/02-enterprise-search-permissions/README.md) | [▶ 运行示例](../apps/02-enterprise-search-permissions/README.md) |
| 03 | [为电信运营商设计一款可发放账单抵扣额度的客服助手](02-engineering/recipes/1-knowledge-systems/03-support-assistant-credits/README.md) | [📖 阅读正文](02-engineering/recipes/1-knowledge-systems/03-support-assistant-credits/README.md) | [▶ 运行示例](../apps/03-support-assistant-credits/README.md) |
| 04 | [为每天 20 万份理赔单据设计信息提取与审核流水线](02-engineering/recipes/1-knowledge-systems/04-document-extraction-review/README.md) | [📖 阅读正文](02-engineering/recipes/1-knowledge-systems/04-document-extraction-review/README.md) | [▶ 运行示例](../apps/04-document-extraction-review/README.md) |
| 05 | [为零售企业设计一套在 Slack 中通过自然语言查询销售数据的系统（Text-to-SQL）](02-engineering/recipes/1-knowledge-systems/05-text-to-sql/README.md) | [📖 阅读正文](02-engineering/recipes/1-knowledge-systems/05-text-to-sql/README.md) | [▶ 运行示例](../apps/05-text-to-sql/README.md) |
| 06 | [设计一套绝不会引用已删除文档的 RAG 数据接入与索引更新机制](02-engineering/recipes/1-knowledge-systems/06-index-freshness/README.md) | [📖 阅读正文](02-engineering/recipes/1-knowledge-systems/06-index-freshness/README.md) | [▶ 运行示例](../apps/06-index-freshness/README.md) |

### 第二部分：智能体

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 07 | [设计一个自动修复持续集成（CI）报错的编程智能体](02-engineering/recipes/2-agents/07-coding-agent-ci/README.md) | [📖 阅读正文](02-engineering/recipes/2-agents/07-coding-agent-ci/README.md) | [▶ 运行示例](../apps/07-coding-agent-ci/README.md) |
| 08 | [在 AI 智能体与 5,000 个内部服务之间设计统一的工具网关](02-engineering/recipes/2-agents/08-tool-gateway/README.md) | [📖 阅读正文](02-engineering/recipes/2-agents/08-tool-gateway/README.md) | [▶ 运行示例](../apps/08-tool-gateway/README.md) |
| 09 | [设计一个自动核对发票与采购订单的持久化智能体工作流](02-engineering/recipes/2-agents/09-durable-agent-workflows/README.md) | [📖 阅读正文](02-engineering/recipes/2-agents/09-durable-agent-workflows/README.md) | [▶ 运行示例](../apps/09-durable-agent-workflows/README.md) |
| 10 | [为 3,000 名销售代表使用的 AI 销售助手设计记忆系统](02-engineering/recipes/2-agents/10-agent-memory/README.md) | [📖 阅读正文](02-engineering/recipes/2-agents/10-agent-memory/README.md) | [▶ 运行示例](../apps/10-agent-memory/README.md) |
| 11 | [设计一个能在 20 分钟内产出带出处简报的多智能体研究助手](02-engineering/recipes/2-agents/11-multi-agent-research/README.md) | [📖 阅读正文](02-engineering/recipes/2-agents/11-multi-agent-research/README.md) | [▶ 运行示例](../apps/11-multi-agent-research/README.md) |
| 12 | [为最高可发起 5,000 美元退款的 AI 智能体设计审批与撤销机制](02-engineering/recipes/2-agents/12-refund-approvals-undo/README.md) | [📖 阅读正文](02-engineering/recipes/2-agents/12-refund-approvals-undo/README.md) | [▶ 运行示例](../apps/12-refund-approvals-undo/README.md) |

### 第三部分：模型服务、延迟与成本

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 13 | [为 40 个团队设计对接 3 家模型供应商的统一大模型网关](02-engineering/recipes/3-serving-and-cost/13-llm-gateway/README.md) | [📖 阅读正文](02-engineering/recipes/3-serving-and-cost/13-llm-gateway/README.md) | [▶ 运行示例](../apps/13-llm-gateway/README.md) |
| 14 | [部署开源权重模型以支撑每秒 2,000 次请求：需要多少张 GPU？](02-engineering/recipes/3-serving-and-cost/14-gpu-fleet-sizing/README.md) | [📖 阅读正文](02-engineering/recipes/3-serving-and-cost/14-gpu-fleet-sizing/README.md) | [▶ 运行示例](../apps/14-gpu-fleet-sizing/README.md) |
| 15 | [为诊所设计一个 800 毫秒内响应的电话智能体](02-engineering/recipes/3-serving-and-cost/15-voice-agent-latency/README.md) | [📖 阅读正文](02-engineering/recipes/3-serving-and-cost/15-voice-agent-latency/README.md) | [▶ 运行示例](../apps/15-voice-agent-latency/README.md) |
| 16 | [在不降低输出质量的前提下，将每月 40 万美元的模型 API 账单砍半](02-engineering/recipes/3-serving-and-cost/16-halving-the-bill/README.md) | [📖 阅读正文](02-engineering/recipes/3-serving-and-cost/16-halving-the-bill/README.md) | [▶ 运行示例](../apps/16-halving-the-bill/README.md) |
| 17 | [在一周内完成 5 亿条商品信息的分类与改写](02-engineering/recipes/3-serving-and-cost/17-batch-pipeline/README.md) | [📖 阅读正文](02-engineering/recipes/3-serving-and-cost/17-batch-pipeline/README.md) | [▶ 运行示例](../apps/17-batch-pipeline/README.md) |
| 18 | [为 SaaS 产品接入 AI 功能，同时杜绝 1 万家客户之间的跨租户数据泄露](../02-engineering/recipes/3-serving-and-cost/18-multi-tenant-isolation/README.md) | [📖 英文原文](../02-engineering/recipes/3-serving-and-cost/18-multi-tenant-isolation/README.md) | [▶ 运行示例](../apps/18-multi-tenant-isolation/README.md) |

### 第四部分：效果评估、安全与治理

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 19 | 为每天都要迭代提示词的团队设计一套效果评估系统 | 📅 12 月 19 日发布 | 12 月 19 日 |
| 20 | 助手上周变差了：如何拿出证据并查出根因？ | 📅 12 月 20 日发布 | 12 月 20 日 |
| 21 | 为会收到攻击者来信的邮件助手设计安全防护 | 📅 12 月 21 日发布 | 12 月 21 日 |
| 22 | 根据医患对话安全起草门诊病历 | 📅 12 月 22 日发布 | 12 月 22 日 |
| 23 | 决定哪些由 AI 生成的安全补丁必须经过人工审核 | 📅 12 月 23 日发布 | 12 月 23 日 |
| 24 | 将 300 条提示词与 200 万用户平滑迁移到新模型 | 📅 12 月 24 日发布 | 12 月 24 日 |

### 第五部分：一线实战场景

| 编号 | 实战案例 | 详解 | 示例程序 |
|---|---|---|---|
| 25 | “我们想上 AI”：如何在一小时内界定银行反欺诈项目的范围？ | 📅 12 月 25 日发布 | 12 月 25 日 |
| 26 | 将 AI 接入一套已有 25 年历史、没有任何 API 的老旧 ERP 系统 | 📅 12 月 26 日发布 | 12 月 26 日 |
| 27 | 用大模型设计面向 1 亿条岗位的人岗匹配排序系统 | 📅 12 月 27 日发布 | 12 月 27 日 |
| 28 | 按企业内部规范审阅合同：该用提示词、RAG 还是微调？ | 📅 12 月 28 日发布 | 12 月 28 日 |
| 29 | 如何将一个 AI 试点项目从 20 名用户推广到覆盖 6 个国家的 8,000 名用户？ | 📅 12 月 29 日发布 | 12 月 29 日 |
| 30 | 为保险公司设计一个理赔处理 AI 智能体 | 📅 12 月 30 日发布 | 12 月 30 日 |
<!-- recipes:end -->

## 继续深入

- 🎓 [**顶尖 1% FDE 大师课（Top 1% FDE Masterclass）**](https://maven.com/pvergadia/fde-masterclass?promoCode=LLPEEPS250)：现场演练需求挖掘、范围界定与方案讲述
- 📬 [**Substack 专栏**](https://priyankavergadia.substack.com)：第一时间收到每个新发布的实战案例
- 💬 [**GitHub 讨论区**](https://github.com/priyankavergadia/fde-cookbook/discussions)：分享你对某个案例的设计思路，或提出疑问
- 🛠️ [**参与贡献**](../CONTRIBUTING.md)：修正错漏或改进示例程序

如果这本手册对你有帮助，欢迎给仓库点个 ⭐，让更多人看到它。
