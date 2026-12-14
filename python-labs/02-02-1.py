# Шаблоны и цепочки запросов
from datetime import date
import json

rows = [
    {"id": 8, "project": "web", "day": "2026-03-02", "text": "Исправлен вход"},
    {"id": 9, "project": "api", "day": "2026-03-02", "text": "Изменён лимит"},
]
start, end = date(2026, 3, 1), date(2026, 3, 8)
assert start < end
selected = [r for r in rows if r["project"] == "web"
            and start <= date.fromisoformat(r["day"]) < end]
payload = {"template": "release-v4", "changes": selected}
print(json.dumps(payload, ensure_ascii=False))
assert [r["id"] for r in selected] == [8]
