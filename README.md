<div align="center">

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

### 全球顶尖大模型统一API网关 — 一站式接入所有主流AI模型

**One Gateway for All Top-Tier AI Models**

[![Price](https://img.shields.io/badge/价格-1:1充值比例-success)](https://ahg.codes)
[![Rate](https://img.shields.io/badge/消耗倍率-0.09x-ff69b4)](https://ahg.codes)
[![Official](https://img.shields.io/badge/原生官方号池-100%25-blue)](https://ahg.codes)
[![OpenAI Compatible](https://img.shields.io/badge/OpenAI-兼容-orange)](https://ahg.codes)
[![Free Trial](https://img.shields.io/badge/免费测试-注册即送-yellowgreen)](https://ahg.codes)

[🌐 官方网站](https://ahg.codes) · [📖 文档中心](https://ahg.codes) · [💬 技术支持](https://ahg.codes)

</div>

---

## 📝 简介 | Introduction

**蓝鹰AI网关（BlueEagle AI Gateway）** 是一个专业的AI大模型统一API中转服务平台，为全球开发者和企业提供**一站式接入全球顶尖大模型**的能力。

我们采用**100%原生官方号池**，无任何掺假、无共享账号、无二次中转，确保您获得与官方完全一致的服务质量。通过智能负载均衡和毫秒级故障切换技术，我们提供**企业级稳定性**与**极致性价比**的完美结合。

> 💡 **核心数据**：充值比例 **1:1**（1元=1美元额度），消耗倍率仅 **0.09x**（官方价格的9%）

---

## ✨ 核心优势 | Key Advantages

| 特性 | 说明 | 优势 |
|------|------|------|
| 💰 **1:1充值比例** | 充值1元人民币 = 1美元官方额度 | 无汇率损失，透明计费 |
| 🎯 **0.09x消耗倍率** | 仅为官方定价的9% | 极致性价比，节省91%成本 |
| 🔒 **100%原生官方号池** | 无掺假、无共享、无二次中转 | 与官方完全一致的质量 |
| ⚖️ **智能负载均衡** | 多账号自动分配请求 | 高并发稳定响应 |
| 🔄 **毫秒级故障切换** | 自动检测并切换故障节点 | 99.99%可用性保障 |
| 🆓 **免费测试额度** | 注册即送测试额度 | 零风险体验 |
| 📋 **完全兼容OpenAI** | 零代码迁移，替换base_url即可 | 无缝对接现有项目 |
| ⏱️ **额度永久有效** | 不清零、不过期 | 用多少付多少 |

---

## 📋 支持模型 | Supported Models

| 服务商 | 模型系列 | 状态 |
|--------|----------|------|
| **OpenAI** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-3.5-Turbo 全系列 | ✅ 已支持 |
| **Anthropic** | Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Sonnet, Claude 3 Haiku 全系列 | ✅ 已支持 |
| **Google** | Gemini 1.5 Pro, Gemini 1.5 Flash, Gemini Ultra 全系列 | ✅ 已支持 |
| **Antigravity** | 全系列模型 | ✅ 已支持 |
| **DeepSeek** | DeepSeek-V2, DeepSeek-Coder | 🚧 即将支持 |
| **阿里巴巴** | 通义千问 Qwen 全系列 | 🚧 即将支持 |
| **Meta** | Llama 3 全系列 | 🚧 即将支持 |

---

## 🚀 快速开始 | Quick Start

### 1. 获取API Key

访问 [https://ahg.codes](https://ahg.codes) 注册账号，获取您的API Key。

### 2. 替换Base URL

将您的OpenAI请求中的 `https://api.openai.com/v1` 替换为：

```
https://ahg.codes/v1
```

### 3. 开始调用

#### cURL 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [{"role": "user", "content": "Hello, BlueEagle!"}]
  }'
```

#### Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "user", "content": "Hello, BlueEagle!"}
    ]
)

print(response.choices[0].message.content)
```

#### Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

async function main() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [{ role: 'user', content: 'Hello, BlueEagle!' }]
  });
  console.log(response.choices[0].message.content);
}

main();
```

---

## 💰 充值与计费 | Pricing

### 计费说明

| 项目 | 说明 |
|------|------|
| **充值比例** | 1:1（充值1元人民币 = 1美元官方额度） |
| **消耗倍率** | 0.09x（实际消耗 = 官方价格 × 0.09） |
| **计费方式** | 按量计费，用多少付多少 |
| **额度有效期** | 永久有效，不清零、不过期 |
| **最低充值** | 无门槛，灵活充值 |

### 价格示例

假设官方GPT-4o的定价为 $0.005/1K tokens：

| 项目 | 官方价格 | 蓝鹰价格 | 节省 |
|------|----------|----------|------|
| GPT-4o 输入 | $0.005 / 1K tokens | $0.00045 / 1K tokens | **91%** |
| GPT-4o 输出 | $0.015 / 1K tokens | $0.00135 / 1K tokens | **91%** |
| Claude 3.5 Sonnet | $0.003 / 1K tokens | $0.00027 / 1K tokens | **91%** |
| Gemini 1.5 Pro | $0.0035 / 1K tokens | $0.000315 / 1K tokens | **91%** |

> 📌 **示例**：充值100元 = 获得100美元额度，实际可消费价值约1111美元的官方服务。

---

## ⚔️ 竞品对比 | Comparison

| 特性 | 蓝鹰AI网关 | 其他中转站A | 其他中转站B | 官方直连 |
|------|------------|-------------|-------------|----------|
| **充值比例** | 1:1 | 1:0.8 | 1:0.9 | - |
| **消耗倍率** | **0.09x** | 0.15x | 0.12x | 1.0x |
| **原生号池** | ✅ 100% | ❌ 共享池 | ❌ 混合池 | ✅ |
| **负载均衡** | ✅ 智能多账号 | ❌ 单账号 | ❌ 单账号 | - |
| **故障切换** | ✅ 毫秒级 | ❌ 手动 | ❌ 无 | - |
| **免费测试** | ✅ 注册即送 | ❌ | ❌ | ✅ 少量 |
| **额度有效期** | ✅ 永久 | ❌ 按月 | ❌ 按年 | - |
| **OpenAI兼容** | ✅ 完全兼容 | ⚠️ 部分 | ⚠️ 部分 | ✅ |

---

## 📁 项目结构 | Project Structure

```
blueeagle-ai-gateway/
├── README.md              # 项目说明文档
├── examples/
│   ├── python_example.py  # Python调用示例
│   ├── node_example.js    # Node.js调用示例
│   └── curl_example.sh    # cURL调用示例
└── LICENSE                # 开源协议
```

---

## 📞 联系与支持 | Support

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 💬 **技术支持**：请通过官网联系客服
- 📧 **商务合作**：请通过官网提交合作申请

---

## ⚠️ 免责声明 | Disclaimer

1. 本服务为AI模型API中转平台，旨在为开发者提供便捷的模型接入服务。
2. 用户在使用本服务时应遵守相关法律法规及第三方服务提供商的使用条款。
3. 本服务不对第三方模型提供商的服务质量、可用性或内容负责。
4. 价格信息可能随市场情况调整，请以官网实时信息为准。
5. 本仓库仅用于项目宣传和技术展示，所有服务以官网实际提供为准。

---

<div align="center">

**🦅 蓝鹰AI网关 — 让AI接入更简单、更便宜、更稳定**

[立即开始使用](https://ahg.codes)

</div>
