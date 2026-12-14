from typing import TypedDict
from langgraph.graph import START, END, StateGraph

class Ticket(TypedDict, total=False):
    title: str
    clean: str
    queue: str

def normalize(state: Ticket):
    return {"clean": state["title"].strip().lower()}

def route(state: Ticket):
    return "tests" if "pytest" in state["clean"] else "triage"

builder = StateGraph(Ticket)
builder.add_node("normalize", normalize)
builder.add_node("tests", lambda s: {"queue": "Тесты"})
builder.add_node("triage", lambda s: {"queue": "Разбор"})
builder.add_edge(START, "normalize")
builder.add_conditional_edges("normalize", route,
                              {"tests": "tests", "triage": "triage"})
builder.add_edge("tests", END)
builder.add_edge("triage", END)
app = builder.compile()

for text, expected in [("  PyTest упал ", "Тесты"), ("Нет ответа", "Разбор")]:
    result = app.invoke({"title": text})
    assert result["queue"] == expected
    print(result["clean"], "→", result["queue"])
