import asyncio
from google.adk.agents import Agent
from google.adk.models.base_llm import BaseLlm
from google.adk.models.llm_response import LlmResponse
from google.adk.runners import InMemoryRunner
from google.genai import types

class LocalModel(BaseLlm):
    async def generate_content_async(self, llm_request, stream=False):
        text = llm_request.contents[-1].parts[0].text
        service = "billing" if "оплат" in text.lower() else "unknown"
        yield LlmResponse(content=types.Content(
            role="model", parts=[types.Part(text=service)]
        ))

async def main():
    agent = Agent(name="triage", model=LocalModel(model="local"),
                  instruction="Определи сервис заявки.")
    runner = InMemoryRunner(agent=agent)
    try:
        for i, question in enumerate(["Не работает оплата", "Нужна помощь"]):
            events = await runner.run_debug(
                question, session_id=f"case_{i}", quiet=True)
            final = [e for e in events if e.is_final_response()][-1]
            answer = final.content.parts[0].text
            print(final.author, question, "→", answer)
            assert answer == ["billing", "unknown"][i]
    finally:
        await runner.close()

asyncio.run(main())
