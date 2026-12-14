import os, asyncio
os.environ["RAGAS_DO_NOT_TRACK"] = "true"

from ragas.metrics.collections import ExactMatch, StringPresence
async def main():
    for text in ["2", "Разрешены 2 попытки", "12"]:
        scores = []
        for metric in [ExactMatch(), StringPresence()]:
            result = await metric.ascore(reference="2",response=text)
            scores.append(result.value)
        print(text, scores)
        if text == "12":
            assert scores == [0,1]
asyncio.run(main())
