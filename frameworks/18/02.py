import asyncio
from claude_agent_sdk import ClaudeAgentOptions, create_sdk_mcp_server, tool
from mcp.shared.memory import create_connected_server_and_client_session

@tool("build", "Проверить сборку", {"number": int})
async def build(args):
    builds = {42: "failed", 43: "passed"}
    n = args.get("number")
    ok = type(n) is int and n in builds
    text = builds[n] if ok else "нет данных"
    return {"content": [{"type": "text", "text": text}], "is_error": not ok}

server = create_sdk_mcp_server(name="ci", tools=[build])
options = ClaudeAgentOptions(
    mcp_servers={"ci": server},
    tools=[], allowed_tools=["mcp__ci__build"], max_turns=3
)

async def main():
    instance = options.mcp_servers["ci"]["instance"]
    async with create_connected_server_and_client_session(instance) as client:
        catalog = await client.list_tools()
        names = [entry.name for entry in catalog.tools]
        print("Каталог:", names)
        assert names == ["build"]
        for n in (42, 44):
            answer = await client.call_tool("build", {"number": n})
            print(n, answer.content[0].text, answer.isError)
            assert bool(answer.isError) == (n == 44)

asyncio.run(main())
