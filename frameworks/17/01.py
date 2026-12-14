from agents import Agent, Model, ModelResponse, Runner, RunConfig, Usage
from openai.types.responses import ResponseOutputMessage, ResponseOutputText

class Local(Model):
    async def get_response(self, *args, **kwargs):
        part = ResponseOutputText(type="output_text", text="Нужен номер сборки", annotations=[])
        message = ResponseOutputMessage(
            id="msg_1", type="message", role="assistant", status="completed", content=[part])
        return ModelResponse(output=[message], usage=Usage(), response_id=None)

    async def stream_response(self, *args, **kwargs):
        raise NotImplementedError("Пример поддерживает только целый ответ")

agent = Agent(name="Help", instructions="Уточняй номер сборки.", model=Local())
config = RunConfig(tracing_disabled=True)
result = Runner.run_sync(agent, "Опять ошибка", run_config=config, max_turns=1)
assert result.final_output == "Нужен номер сборки"
print(result.last_agent.name, "→", result.final_output)
print("Ответов модели:", len(result.raw_responses))
