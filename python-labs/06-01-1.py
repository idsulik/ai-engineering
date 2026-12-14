# RAG — как найти основание для ответа
import re

docs = {
    "rules#1": ("Оплата картой", "Допускается два повтора."),
    "rules#2": ("Оплата картой", "Исключение — неизвестный статус."),
    "rules#3": ("Доставка", "Срок два дня.")}
def words(text):
    return set(re.findall(r"\w+", text.lower()))

q = words("Оплата картой")
hits = []
for key, (title, body) in docs.items():
    score = len(q & words(title + " " + body))
    if score:
        hits.append((score, key, body))
for score, key, body in sorted(hits, key=lambda x: -x[0])[:2]:
    print(f"[{key}] {body}")
