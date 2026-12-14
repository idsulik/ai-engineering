import asyncio
import json
from claude_agent_sdk import ClaudeAgentOptions, ResultMessage, Transport, query, tool

@tool("build", "Проверить сборку", {"number": int})
async def build(args):
    state = {42: "failed", 43: "passed"}.get(args["number"])
    return {"content": [{"type": "text", "text": state or "unknown"}],
            "is_error": state is None}

class Replay(Transport):
    def __init__(self):
        self.queue = asyncio.Queue()
        self.ready = False

    async def connect(self):
        self.ready = True

    def is_ready(self):
        return self.ready

    async def write(self, data):
        msg = json.loads(data)
        if msg["type"] == "control_request":
            await self.queue.put({
                "type": "control_response",
                "response": {"subtype": "success",
                             "request_id": msg["request_id"], "response": {}}
            })
        elif msg["type"] == "user":
            number = int(msg["message"]["content"])
            observation = await build.handler({"number": number})
            text = observation["content"][0]["text"]
            await self.queue.put({
                "type": "result", "subtype": "success",
                "session_id": "local", "duration_ms": 1,
                "duration_api_ms": 0, "num_turns": 1,
                "is_error": False, "result": text
            })

    async def read_messages(self):
        while (item := await self.queue.get()) is not None:
            yield item

    async def end_input(self):
        await self.queue.put(None)

    async def close(self):
        self.ready = False

async def report(number):
    options = ClaudeAgentOptions(max_turns=2, tools=[])
    async for msg in query(prompt=str(number), options=options, transport=Replay()):
        if isinstance(msg, ResultMessage):
            if msg.is_error:
                raise RuntimeError("Сеанс прерван")
            verdict = {"passed": "готово", "failed": "исправить"}
            print(number, msg.result, "→", verdict.get(msg.result, "проверить вручную"))

async def main():
    async with asyncio.timeout(10):
        for number in [42, 43, 44]:
            await report(number)

asyncio.run(main())
