from agents import (
    Agent, Model, ModelResponse, Runner, RunConfig, Usage, MaxTurnsExceeded, function_tool,
)
from openai.types.responses import ResponseFunctionToolCall, ResponseOutputMessage, ResponseOutputText

@function_tool
def test_name() -> str:
    """Название упавшего теста для демонстрационной сборки 42."""
    return "test_rounding"

class Script(Model):
    async def get_response(self, *args, **kwargs):
        history = kwargs["input"]
        last = history[-1] if isinstance(history, list) else {}
        if kwargs["handoffs"]:
            item = ResponseFunctionToolCall(type="function_call", call_id="handoff_1",
                name=kwargs["handoffs"][0].tool_name, arguments="{}")
        elif last.get("call_id") != "lookup_1":
            item = ResponseFunctionToolCall(type="function_call", call_id="lookup_1",
                name="test_name", arguments="{}")
        else:
            text = ResponseOutputText(type="output_text", annotations=[],
                                      text="Проверить " + last["output"])
            item = ResponseOutputMessage(id="msg_3", type="message", role="assistant",
                                         status="completed", content=[text])
        return ModelResponse(output=[item], usage=Usage(), response_id=None)

    async def stream_response(self, *args, **kwargs):
        raise NotImplementedError

tester = Agent(name="Tester", model=Script(), tools=[test_name])
entry = Agent(name="Entry", model=Script(), handoffs=[tester])
config = RunConfig(tracing_disabled=True)

for limit in (2, 3):
    try:
        result = Runner.run_sync(entry, "Сборка 42", run_config=config, max_turns=limit)
    except MaxTurnsExceeded:
        assert limit == 2
        print(limit, "→ лимит, передать человеку")
    else:
        assert limit == 3 and result.last_agent.name == "Tester"
        assert result.final_output == "Проверить test_rounding"
        print(limit, "→", result.last_agent.name, "→", result.final_output)
