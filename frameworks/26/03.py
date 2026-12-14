import os, asyncio
os.environ["RAGAS_DO_NOT_TRACK"] = "true"

from ragas.messages import HumanMessage, AIMessage, ToolCall
from ragas.metrics.collections import ToolCallF1

async def main():
    a = ToolCall(name="read",args={"id":"A"})
    x = ToolCall(name="read",args={"id":"X"})
    for calls in [[a,x],[a,a],[x]]:
        messages = [HumanMessage(content="Прочитай A"),
                    AIMessage(content="Читаю",tool_calls=calls)]
        result = await ToolCallF1().ascore(
            user_input=messages,reference_tool_calls=[a])
        print(len(calls),round(result.value,3))
asyncio.run(main())
