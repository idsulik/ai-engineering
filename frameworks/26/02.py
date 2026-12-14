import os, asyncio
os.environ["RAGAS_DO_NOT_TRACK"] = "true"

from ragas import SingleTurnSample
from ragas.metrics import IDBasedContextPrecision, IDBasedContextRecall

async def main():
    item = SingleTurnSample(user_input="Какие правила и исключения?",
        retrieved_context_ids=["A","X","B"],
        reference_context_ids=["A","B","C"])
    for metric in [IDBasedContextPrecision(),IDBasedContextRecall()]:
        score = await metric.single_turn_ascore(item)
        print(metric.name,round(score,3))
        assert abs(score - 2/3)<1e-6
asyncio.run(main())
