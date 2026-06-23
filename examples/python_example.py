"""
蓝鹰AI网关 - Python调用示例
BlueEagle AI Gateway - Python Usage Example

官方文档: https://ahg.codes
"""

from openai import OpenAI

# 配置API客户端
client = OpenAI(
    api_key="YOUR_API_KEY",  # 替换为您的API Key
    base_url="https://ahg.codes/v1"
)


def chat_completion_example():
    """基础对话示例"""
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "你是一个有用的AI助手。"},
            {"role": "user", "content": "你好，请介绍一下蓝鹰AI网关的优势。"}
        ],
        temperature=0.7,
        max_tokens=2000
    )
    print("=== 基础对话 ===")
    print(response.choices[0].message.content)
    print()


def streaming_example():
    """流式输出示例"""
    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "用Python写一个快速排序算法"}
        ],
        stream=True
    )
    print("=== 流式输出 ===")
    for chunk in stream:
        if chunk.choices[0].delta.content is not None:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print("\n")


def multi_model_example():
    """多模型调用示例"""
    models = ["gpt-4o", "claude-3-5-sonnet", "gemini-1.5-pro"]
    prompt = "用一句话解释什么是人工智能。"

    for model in models:
        try:
            response = client.chat.completions.create(
                model=model,
                messages=[{"role": "user", "content": prompt}],
                max_tokens=100
            )
            print(f"=== {model} ===")
            print(response.choices[0].message.content)
            print()
        except Exception as e:
            print(f"{model} 调用失败: {e}")


def function_calling_example():
    """函数调用示例"""
    tools = [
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
    ]

    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[{"role": "user", "content": "北京今天天气怎么样？"}],
        tools=tools,
        tool_choice="auto"
    )
    print("=== 函数调用 ===")
    print(response.choices[0].message)


if __name__ == "__main__":
    print("🦅 蓝鹰AI网关 - Python示例\n")

    # 运行示例（按需取消注释）
    chat_completion_example()
    # streaming_example()
    # multi_model_example()
    # function_calling_example()
