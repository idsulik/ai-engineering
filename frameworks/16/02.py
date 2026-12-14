from operator import add
from typing import Annotated, TypedDict
from langgraph.graph import START, END, StateGraph

class Review(TypedDict):
    candidates: list[int]
    attempts: int
    limit: int
    passed: bool
    log: Annotated[list[str], add]

def propose(s: Review):
    i = s["attempts"]
    return {"attempts": i + 1, "log": [f"шаг {i+1}"]}

def check(s: Review):
    limit = s["candidates"][s["attempts"] - 1]
    ok = [x <= limit for x in (9, 10, 11)] == [True, True, False]
    return {"passed": ok, "log": [f"порог {limit}: {ok}"]}

def decide(s: Review):
    if s["passed"] or s["attempts"] >= s["limit"]:
        return "stop"
    return "retry"

g = StateGraph(Review)
g.add_node("propose", propose)
g.add_node("check", check)
g.add_edge(START, "propose")
g.add_edge("propose", "check")
g.add_conditional_edges("check", decide, {"retry": "propose", "stop": END})
app = g.compile()

def run(candidates, limit):
    if not 1 <= limit <= len(candidates):
        raise ValueError("Нужен хотя бы один вариант на каждую попытку")
    state = app.invoke({"candidates": candidates, "limit": limit,
                        "attempts": 0, "passed": False, "log": []})
    print(" → ".join(state["log"]))
    return state

assertions = [run([9, 10], 2), run([9, 10], 1), run([10, 11], 2)]
assert [(s["passed"], s["attempts"]) for s in assertions] == [
    (True, 2), (False, 1), (True, 1)]
