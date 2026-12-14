
import asyncio, sys
from mcp import ClientSession, StdioServerParameters
from mcp.client.stdio import stdio_client

async def main():
    params = StdioServerParameters(
        command=sys.executable, args=["server.py"])
    async with stdio_client(params) as (r, w):
        async with ClientSession(r, w) as s:
            await s.initialize()
            catalog = await s.list_tools()
            assert any(t.name == "build_status"
                       for t in catalog.tools)
            out = await s.call_tool("build_status", {"number": 42})
            if out.isError:
                raise RuntimeError("Ошибка инструмента")
            print(out.content[0].text)

asyncio.run(main())