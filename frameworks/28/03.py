import os
os.environ["LITELLM_LOCAL_MODEL_COST_MAP"] = "True"
from litellm import completion

balance = 20
for i in range(3):
    cap = 3 + 9
    if balance < cap:
        print("Отказ",i+1,balance)
        break
    balance -= cap
    answer = completion(model="openai/gpt-4o-mini",
        messages=[{"role":"user","content":"Тест"}],
        mock_response="Ответ",max_tokens=9)
    actual = 3 + 5
    assert actual <= cap
    balance += cap-actual
    print(i+1,answer.choices[0].message.content,balance)
assert balance == 4
