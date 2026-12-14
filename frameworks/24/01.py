from tempfile import TemporaryDirectory

from inspect_ai import Task, eval
from inspect_ai.dataset import Sample
from inspect_ai.model import ModelOutput
from inspect_ai.scorer import match
from inspect_ai.solver import solver


@solver
def route():
    async def solve(state, generate):
        group = "pay" if "карта" in state.input_text.lower() else "ship"
        state.output = ModelOutput.from_content("local", group)
        return state
    return solve


task = Task(
    dataset=[
        Sample(id=1, input="Карта отклонена", target="pay"),
        Sample(id=2, input="Курьер опаздывает", target="ship"),
        Sample(id=3, input="Дважды сняли деньги", target="pay"),
    ],
    solver=route(),
    scorer=match(location="exact"),
)
with TemporaryDirectory() as folder:
    log = eval(task, model="mockllm/model", display="none", log_dir=folder)[0]
    assert log.status == "success", log.error
    accuracy = log.results.scores[0].metrics["accuracy"].value
    for sample in sorted(log.samples, key=lambda row: row.id):
        print(sample.id, sample.output.completion, "→", sample.target)
    print("Точность", round(accuracy, 3))
    assert abs(accuracy - 2 / 3) < 1e-6
