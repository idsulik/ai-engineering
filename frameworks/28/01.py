import os
os.environ["LITELLM_LOCAL_MODEL_COST_MAP"] = "True"
from litellm import completion

def ask(question, fixture):
    reply = completion(model="openai/gpt-4o-mini",
        messages=[{"role":"user","content":question}],
        mock_response=fixture)
    text = reply.choices[0].message.content
    if not text or not text.strip():
        raise ValueError("Нет текста")
    return text.strip()
print(ask("Состояние?", " Готово "))
try:
    ask("Состояние?", "   ")
except ValueError as exc:
    print(exc)
