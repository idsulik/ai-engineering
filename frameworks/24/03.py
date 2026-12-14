from tempfile import TemporaryDirectory

from inspect_ai import Task, eval
from inspect_ai.dataset import Sample
from inspect_ai.log import read_eval_log
from inspect_ai.model import ModelOutput
from inspect_ai.scorer import match
from inspect_ai.solver import solver


@solver
def route(keywords):
    async def solve(state, generate):
        text = state.input_text.lower()
        group = "pay" if any(k in text for k in keywords) else "ship"
        state.output = ModelOutput.from_content("local", group)
        return state
    return solve


cases = [
    ("Карта отклонена", "pay"),
    ("Курьер опаздывает", "ship"),
    ("Дважды сняли деньги", "pay"),
    ("Когда придут деньги?", "pay"),
    ("Передать деньги курьеру при получении", "ship"),
]


def run(version, keywords, folder):
    task = Task(
        name=version,
        dataset=[Sample(id=i, input=q, target=a)
                 for i, (q, a) in enumerate(cases, 1)],
        solver=route(keywords),
        scorer=match(location="exact"),
    )
    log = eval(task, model="mockllm/model", display="none", log_dir=folder)[0]
    assert log.status == "success", log.error
    saved = read_eval_log(log.location)
    assert len(saved.samples) == len(cases)
    return {s.id: s.output.completion == s.target for s in saved.samples}


with TemporaryDirectory() as folder:
    a = run("baseline", ["карта"], folder)
    b = run("candidate", ["карта", "деньги"], folder)
    assert set(a) == set(b) == set(range(1, len(cases) + 1))
    fixed = sorted(i for i in a if b[i] and not a[i])
    broken = sorted(i for i in a if a[i] and not b[i])
    print("Успехов", sum(a.values()), "→", sum(b.values()))
    print("Исправлены", fixed, "Регрессии", broken)
    print("Выпуск", "ДА" if fixed and not broken else "СТОП")
    assert fixed == [3, 4] and broken == [5]
