#!/bin/bash

# 蓝鹰AI网关 - cURL调用示例
# BlueEagle AI Gateway - cURL Usage Example
#
# 官方文档: https://ahg.codes

API_KEY="YOUR_API_KEY"  # 替换为您的API Key
BASE_URL="https://ahg.codes/v1"

echo "🦅 蓝鹰AI网关 - cURL示例"
echo ""

# 1. 基础对话示例
echo "=== 基础对话 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "你是一个有用的AI助手。"},
      {"role": "user", "content": "你好，请介绍一下蓝鹰AI网关的优势。"}
    ],
    "temperature": 0.7,
    "max_tokens": 2000
  }' | jq -r '.choices[0].message.content'

echo ""
echo ""

# 2. 流式输出示例
echo "=== 流式输出 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "用Python写一个快速排序算法"}
    ],
    "stream": true
  }'

echo ""
echo ""

# 3. 多模型调用示例
echo "=== 多模型调用 ==="

# GPT-4o
echo "--- GPT-4o ---"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "用一句话解释什么是人工智能。"}
    ],
    "max_tokens": 100
  }' | jq -r '.choices[0].message.content'

echo ""

# Claude 3.5 Sonnet
echo "--- Claude 3.5 Sonnet ---"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "claude-3-5-sonnet",
    "messages": [
      {"role": "user", "content": "用一句话解释什么是人工智能。"}
    ],
    "max_tokens": 100
  }' | jq -r '.choices[0].message.content'

echo ""

# Gemini 1.5 Pro
echo "--- Gemini 1.5 Pro ---"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gemini-1.5-pro",
    "messages": [
      {"role": "user", "content": "用一句话解释什么是人工智能。"}
    ],
    "max_tokens": 100
  }' | jq -r '.choices[0].message.content'

echo ""
echo ""

# 4. 函数调用示例
echo "=== 函数调用 ==="
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "北京今天天气怎么样？"}
    ],
    "tools": [
      {
        "type": "function",
        "function": {
          "name": "get_weather",
          "description": "获取指定城市的天气信息",
          "parameters": {
            "type": "object",
            "properties": {
              "city": {
                "type": "string",
                "description": "城市名称"
              }
            },
            "required": ["city"]
          }
        }
      }
    ],
    "tool_choice": "auto"
  }' | jq '.choices[0].message'

echo ""

# 5. 查看可用模型列表
echo "=== 可用模型列表 ==="
curl -s "$BASE_URL/models" \
  -H "Authorization: Bearer $API_KEY" | jq '.data[].id'

echo ""
echo "✅ 示例执行完成"
