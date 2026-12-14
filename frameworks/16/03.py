from typing import TypedDict
from langgraph.graph import START, END, StateGraph
from langgraph.checkpoint.memory import InMemorySaver
from langgraph.types import Command, interrupt

class Case(TypedDict, total=False):
    ticket: int
    passed: bool
    status: str

def assess(s: Case):
    return {"status": "ожидание" if s["passed"] else "тесты упали"}

def review(s: Case):
    reply = interrupt({"ticket": s["ticket"], "question": "Принять патч?"})
    return {"status": "согласован" if reply is True else "отклонён"}

g = StateGraph(Case)
g.add_node("assess", assess)
g.add_node("review", review)
g.add_edge(START, "assess")
g.add_conditional_edges("assess", lambda s: s["passed"], {True: "review", False: END})
g.add_edge("review", END)
app = g.compile(checkpointer=InMemorySaver())

def config(ticket):
    return {"configurable": {"thread_id": f"case-{ticket}"}}

for ticket, passed in [(7, True), (8, True), (9, False)]:
    result = app.invoke({"ticket": ticket, "passed": passed}, config(ticket), version="v2")
    assert bool(result.interrupts) == passed
    print(ticket, result.interrupts[0].value["question"] if passed else result.value["status"])

for ticket, answer in [(8, False), (7, True)]:
    final = app.invoke(Command(resume=answer), config(ticket), version="v2")
    assert final.value["ticket"] == ticket and not final.interrupts
    print(ticket, final.value["status"])
