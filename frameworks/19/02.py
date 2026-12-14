import os
os.environ["PYDANTIC_AI_NO_BANNER"] = "1"
os.environ["PYDANTIC_AI_NO_VERSION_CHECK"] = "1"

from dataclasses import dataclass
from pydantic_ai import Agent, RunContext
from pydantic_ai.messages import ModelResponse, ToolCallPart, ToolReturnPart, TextPart
from pydantic_ai.models.function import FunctionModel

@dataclass(frozen=True)
class Queue:
    remaining: int

def scenario(messages, info):
    last = messages[-1].parts[-1]
    if isinstance(last, ToolReturnPart):
        return ModelResponse(parts=[TextPart(str(last.content))])
    call = ToolCallPart(info.function_tools[0].name, {"minutes": 12})
    return ModelResponse(parts=[call])

agent = Agent(FunctionModel(scenario), deps_type=Queue)

@agent.tool
def fits(ctx: RunContext[Queue], minutes: int) -> str:
    """Проверяет, хватает ли доступных минут в очереди."""
    if minutes < 1:
        return "ошибка оценки"
    return "поместится" if minutes <= ctx.deps.remaining else "нужна отсрочка"

for available, expected in [(11, "нужна отсрочка"), (12, "поместится")]:
    result = agent.run_sync("Поместится ли сборка?", deps=Queue(available))
    assert result.output == expected
    print(available, "→", result.output)
