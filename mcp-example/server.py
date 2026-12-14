# server.py
from mcp.server.fastmcp import FastMCP

app = FastMCP("CI")

@app.tool()
def build_status(number: int) -> str:
    """Читает итог сборки по номеру."""
    if number != 42:
        raise ValueError("Нет такой сборки")
    return "Тест оплаты упал"

if __name__ == "__main__":
    app.run(transport="stdio")

