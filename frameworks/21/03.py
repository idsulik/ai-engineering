import asyncio
from google.adk import Agent, Workflow
from google.adk.workflow import START
from google.adk.models.base_llm import BaseLlm
from google.adk.models.llm_response import LlmResponse
from google.adk.runners import InMemoryRunner
from google.genai import types

class LocalModel(BaseLlm):
    async def generate_content_async(self, llm_request, stream=False):
        if self.model == "classify":
            text = llm_request.contents[-1].parts[0].text
            result = "billing" if "оплат" in text.lower() else "unknown"
        else:
            instruction = str(llm_request.config.system_instruction)
            result = "payments" if "SERVICE=billing" in instruction else "manual"
        yield LlmResponse(content=types.Content(
            role="model", parts=[types.Part(text=result)]
        ))

async def main():
    first = Agent(name="triage", model=LocalModel(model="classify"),
                  instruction="Определи сервис.", output_key="service")
    second = Agent(name="routing", model=LocalModel(model="route"),
                   instruction="Назначь группу. SERVICE={service}", output_key="owner")
    chain = Workflow(name="dispatch", edges=[(START, first), (first, second)])
    runner = InMemoryRunner(node=chain, app_name="desk")
    try:
        for q, expected in [("Ошибка оплаты", "payments"), ("Нужен совет", "manual")]:
            session = await runner.session_service.create_session(
                app_name="desk", user_id="demo")
            msg = types.Content(role="user", parts=[types.Part(text=q)])
            async for event in runner.run_async(
                user_id="demo", session_id=session.id, new_message=msg
            ):
                if event.is_final_response() and event.content:
                    print(event.author, "→", event.content.parts[0].text)
            saved = await runner.session_service.get_session(
                app_name="desk", user_id="demo", session_id=session.id)
            assert saved.state["owner"] == expected
            print(q, "→", saved.state["service"], "→", saved.state["owner"])
    finally:
        await runner.close()

asyncio.run(main())
