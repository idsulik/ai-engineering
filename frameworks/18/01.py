import asyncio
from claude_agent_sdk import tool

builds = {42: "failed", 43: "passed"}

@tool("build", "Прочитать итог сборки", {"number": int})
async def build(args):
    n = args.get("number")
    ok = type(n) is int and n in builds
    text = builds[n] if ok else "нет данных"
    return {"content": [{"type": "text", "text": text}], "is_error": not ok}

async def main():
    for value, expected in [(42, "failed"), (43, "passed"),
                            (44, "нет данных"), ("42", "нет данных")]:
        result = await build.handler({"number": value})
        text = result["content"][0]["text"]
        print(repr(value), text, "ошибка вызова:", result["is_error"])
        assert text == expected
        assert result["is_error"] == (expected == "нет данных")

asyncio.run(main())
