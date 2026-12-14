import asyncio
from google.adk.agents import Agent
from google.adk.agents.run_config import RunConfig
from google.adk.models.base_llm import BaseLlm
from google.adk.models.llm_response import LlmResponse
from google.adk.runners import InMemoryRunner
from google.genai import types

def lookup(service: str) -> dict:
    """Узнать группу, отвечающую за сервис."""
    return {"owner": {"billing": "payments"}.get(service, "manual")}

class LocalModel(BaseLlm):
    async def generate_content_async(self, llm_request, stream=False):
        last = llm_request.contents[-1].parts[0]
        if last.function_response is None:
            service = "billing" if "оплат" in last.text.lower() else "unknown"
            part = types.Part.from_function_call(
                name="lookup", args={"service": service})
        else:
            part = types.Part(text=last.function_response.response["owner"])
        yield LlmResponse(content=types.Content(role="model", parts=[part]))

async def main():
    agent = Agent(name="router", model=LocalModel(model="local"),
                  instruction="Найди группу через lookup.", tools=[lookup])
    runner = InMemoryRunner(agent=agent)
    try:
        session = await runner.session_service.create_session(
            app_name=runner.app_name, user_id="demo")
        question = types.Content(role="user", parts=[types.Part(text="Сбой оплаты")])
        history = []
        async for event in runner.run_async(
            user_id="demo", session_id=session.id, new_message=question,
            run_config=RunConfig(max_llm_calls=3)
        ):
            for call in event.get_function_calls():
                print("Вызов:", call.name, call.args["service"])
                history.append(call.name)
            for reply in event.get_function_responses():
                print("Группа:", reply.response["owner"])
            if event.is_final_response() and event.content:
                history.append(event.content.parts[0].text)
        print("Путь:", history)
        assert history == ["lookup", "payments"]
    finally:
        await runner.close()

asyncio.run(main())
