import os
os.environ["PYDANTIC_AI_NO_BANNER"] = "1"
os.environ["PYDANTIC_AI_NO_VERSION_CHECK"] = "1"

from dataclasses import dataclass
from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext, ModelRetry, UnexpectedModelBehavior
from pydantic_ai.messages import ModelResponse, ToolCallPart, ToolReturnPart
from pydantic_ai.models.function import FunctionModel

@dataclass(frozen=True)
class Queue:
    remaining: int

class Plan(BaseModel):
    minutes: int = Field(ge=1, le=60)
    parallel: int = Field(ge=1, le=4)

def scenario(messages, info):
    retry = any(isinstance(p, ToolReturnPart) and p.outcome == 'retried'
                for p in messages[-1].parts)
    fields = {"minutes": 10, "parallel": 1 if retry else 2}
    return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name, fields)])

agent = Agent(FunctionModel(scenario), deps_type=Queue, output_type=Plan, retries=1)

@agent.output_validator
def within_budget(ctx: RunContext[Queue], plan: Plan) -> Plan:
    if plan.minutes * plan.parallel > ctx.deps.remaining:
        raise ModelRetry("Уменьши число параллельных задач и проверь общий расход.")
    return plan

for available, expected in [(20, 2), (15, 1), (5, None)]:
    try:
        result = agent.run_sync("Подготовь план", deps=Queue(available))
    except UnexpectedModelBehavior as error:
        if expected is not None or not isinstance(error.__cause__, ModelRetry):
            raise
        print(available, "→ передать оператору")
    else:
        assert result.output.parallel == expected
        print(available, "→", result.output.model_dump())
