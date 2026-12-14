# Данные, права на код и правила ЕС
from datetime import datetime

event = {"time": "2026-03-04T15:40:00+00:00",
         "version": "v2", "ms": 830,
         "email": "demo@example.org", "prompt": "Учебная заявка"}

def metrics(row):
    if row["version"] not in ("v1", "v2"):
        raise ValueError("Неизвестная версия")
    if type(row["ms"]) is not int or row["ms"] < 0:
        raise ValueError("Неверная длительность")
    day = datetime.fromisoformat(row["time"]).date().isoformat()
    return {"day": day, "version": row["version"], "ms": row["ms"]}

result = metrics(event)
assert metrics(dict(event, private_comment="Только для автора")) == result
assert set(result) == {"day", "version", "ms"}
print(result)
