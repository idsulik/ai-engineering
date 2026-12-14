import os
os.environ["LITELLM_LOCAL_MODEL_COST_MAP"] = "True"
from litellm import completion

pool = [("основной","A",8000),("другой","B",16000),
        ("запасной","A",6000)]
def route(size, region):
    for name,zone,limit in pool:
        if region != zone or size > limit:
            continue
        try:
            if name == "основной":
                raise TimeoutError
            response = completion(model="openai/gpt-4o-mini",
                messages=[{"role":"user","content":"Статус?"}],
                mock_response="готово")
            return name,response.choices[0].message.content
        except TimeoutError:
            print("Истекло время:",name)
    raise RuntimeError("Маршрута нет")
print(route(5000,"A"))
