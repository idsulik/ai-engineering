from agents import Agent, Model, ModelResponse, Runner, RunConfig, Usage, function_tool
from openai.types.responses import (
    ResponseFunctionToolCall, ResponseOutputMessage, ResponseOutputText,
)

@function_tool
def status(number: int) -> str:
    """Возвращает результат локальной учебной сборки."""
    return {42: "ошибка тестов", 43: "успех"}.get(number, "нет данных")

class Lookup(Model):
    def __init__(self, number):
        self.number = number

    async def get_response(self, *args, **kwargs):
        history = kwargs["input"]
        last = history[-1] if isinstance(history, list) else {}
        if last.get("type") == "function_call_output":
            assert last["call_id"] == "call_1"
            text = ResponseOutputText(type="output_text", text=last["output"], annotations=[])
            item = ResponseOutputMessage(id="msg_2", type="message", role="assistant",
                                         status="completed", content=[text])
        else:
            import json
            item = ResponseFunctionToolCall(
                type="function_call", call_id="call_1", name="status",
                arguments=json.dumps({"number": self.number}))
        return ModelResponse(output=[item], usage=Usage(), response_id=None)

    async def stream_response(self, *args, **kwargs):
        raise NotImplementedError

for n, expected in [(42, "ошибка тестов"), (43, "успех"), (44, "нет данных")]:
    agent = Agent(name="Build", model=Lookup(n), tools=[status])
    result = Runner.run_sync(agent, f"Статус {n}?", max_turns=2,
                             run_config=RunConfig(tracing_disabled=True))
    assert len(result.raw_responses) == 2 and result.final_output == expected
    print(n, "→", result.final_output)
