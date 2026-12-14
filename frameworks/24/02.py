import json
from tempfile import TemporaryDirectory

from inspect_ai import Task, eval
from inspect_ai.dataset import Sample
from inspect_ai.model import ModelOutput
from inspect_ai.scorer import CORRECT, INCORRECT, Score, accuracy, scorer
from inspect_ai.solver import solver


@solver
def replay():
    async def solve(state, generate):
        state.output = ModelOutput.from_content("local", state.input_text)
        return state
    return solve


@scorer(metrics=[accuracy()])
def check_route():
    async def score(state, target):
        try:
            obj = json.loads(state.output.completion)
        except json.JSONDecodeError:
            return Score(value=INCORRECT, explanation="Синтаксис JSON")
        if not isinstance(obj, dict) or set(obj) != {"team"}:
            return Score(value=INCORRECT, explanation="Набор полей")
        if obj["team"] != target.text:
            return Score(value=INCORRECT, explanation="Неверная команда")
        return Score(value=CORRECT, explanation="Верно")
    return score


responses = ['{"team":"pay"}', 'pay', '{"team":"ship"}',
             '{"team":"pay","extra":1}']
task = Task(
    dataset=[Sample(id=i, input=r, target="pay")
             for i, r in enumerate(responses, 1)],
    solver=replay(),
    scorer=check_route(),
)
with TemporaryDirectory() as folder:
    log = eval(task, model="mockllm/model", display="none", log_dir=folder)[0]
    assert log.status == "success", log.error
    for row in sorted(log.samples, key=lambda x: x.id):
        result = row.scores["check_route"]
        print(row.id, result.value, result.explanation)
    accuracy_value = log.results.scores[0].metrics["accuracy"].value
    print("Точность", accuracy_value)
    assert accuracy_value == 0.25
