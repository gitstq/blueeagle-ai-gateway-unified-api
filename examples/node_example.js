/**
 * 蓝鹰AI网关 - Node.js调用示例
 * BlueEagle AI Gateway - Node.js Usage Example
 *
 * 官方文档: https://ahg.codes
 */

import OpenAI from 'openai';

// 配置API客户端
const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',  // 替换为您的API Key
  baseURL: 'https://ahg.codes/v1'
});

/**
 * 基础对话示例
 */
async function chatCompletionExample() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: '你是一个有用的AI助手。' },
      { role: 'user', content: '你好，请介绍一下蓝鹰AI网关的优势。' }
    ],
    temperature: 0.7,
    max_tokens: 2000
  });
  console.log('=== 基础对话 ===');
  console.log(response.choices[0].message.content);
  console.log();
}

/**
 * 流式输出示例
 */
async function streamingExample() {
  const stream = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'user', content: '用JavaScript写一个快速排序算法' }
    ],
    stream: true
  });

  console.log('=== 流式输出 ===');
  for await (const chunk of stream) {
    if (chunk.choices[0]?.delta?.content) {
      process.stdout.write(chunk.choices[0].delta.content);
    }
  }
  console.log('\n');
}

/**
 * 多模型调用示例
 */
async function multiModelExample() {
  const models = ['gpt-4o', 'claude-3-5-sonnet', 'gemini-1.5-pro'];
  const prompt = '用一句话解释什么是人工智能。';

  for (const model of models) {
    try {
      const response = await client.chat.completions.create({
        model: model,
        messages: [{ role: 'user', content: prompt }],
        max_tokens: 100
      });
      console.log(`=== ${model} ===`);
      console.log(response.choices[0].message.content);
      console.log();
    } catch (error) {
      console.error(`${model} 调用失败:`, error.message);
    }
  }
}

/**
 * 函数调用示例
 */
async function functionCallingExample() {
  const tools = [
    {
      type: 'function',
      function: {
        name: 'get_weather',
        description: '获取指定城市的天气信息',
        parameters: {
          type: 'object',
          properties: {
            city: {
              type: 'string',
              description: '城市名称'
            }
          },
          required: ['city']
        }
      }
    }
  ];

  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [{ role: 'user', content: '北京今天天气怎么样？' }],
    tools: tools,
    tool_choice: 'auto'
  });
  console.log('=== 函数调用 ===');
  console.log(response.choices[0].message);
}

// 运行示例
console.log('🦅 蓝鹰AI网关 - Node.js示例\n');

// 按需取消注释运行对应示例
chatCompletionExample();
// streamingExample();
// multiModelExample();
// functionCallingExample();
