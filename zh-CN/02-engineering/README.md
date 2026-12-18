# 上篇：工程能力

工程能力是底线。凡是能拿到 FDE 录用通知的人都具备扎实的工程功底，所以这块必须打牢。

## 需要掌握哪些硬本事

| 能力方向 | 核心内容 | 对应练习 |
|---|---|---|
| **大模型应用开发** | 检索增强生成（RAG）及其常见失效场景、智能体与工具调用、结构化输出、上下文工程、MCP 协议 | [实战案例 01–12](recipes/README.md) |
| **AI 系统设计** | 在传统系统设计的基础上，补齐 AI 特有的核心要素与组件：Token 预算、延迟预算、智能体执行循环、统一网关 | [实战案例 13–18](recipes/README.md#part-3-serving-latency-and-cost) |
| **评估工程** | 标准评测集（Golden Set）、大模型裁判（LLM-as-judge）、回归测试集、上线放行标准。光看日志和链路追踪，并不能告诉你回答本身对不对 | [实战案例 19–20](recipes/README.md#part-4-evals-safety-and-governance) |
| **安全与合规** | 提示词注入防护、人工审批机制、受监管数据的处理、欧盟《人工智能法案》（EU AI Act）以及客户所在行业的监管规范 | [实战案例 21–24](recipes/README.md#part-4-evals-safety-and-governance) |
| **一线交付能力** | 厘清模糊的需求、对接没有 API 的老旧系统、把小范围试点真正推进到全面投产 | [实战案例 25–30](recipes/README.md#part-5-in-the-field) |

## 这一部分怎么学最有效

1. 先掌握[七步答题法](seven-step-answer.md)。
2. 挑一个[实战案例](recipes/README.md)，定一个 45 分钟的倒计时，先自己动手把方案画出来，再去对照正文。
3. 跑一遍对应的[示例程序](../../apps/README.md)，故意改坏某处逻辑，看看哪条测试用例能把这个问题拦下来。

**下一章：** [下篇：软实力 →](../03-soft-skills/README.md)
