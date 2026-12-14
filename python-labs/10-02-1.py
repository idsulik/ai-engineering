# Шлюз, маршрутизация и резервный провайдер
# Python 3. Поля каждой записи в порядке объявления.
from typing import NamedTuple

class Model(NamedTuple):
    name: str
    region: str
    supports_tools: bool
    window: int
    quota: int
    price: float  # оценка цены этого запроса
    healthy: bool

models = [Model("A", "EU", False, 8000, 9000, 0.01, True),
          Model("B", "EU", True, 16000, 7000, 0.04, True)]

def route(pool, region, tokens, need_tools):
    allowed = [m for m in pool if m.region == region
               and (not need_tools or m.supports_tools)
               and tokens <= min(m.window, m.quota)
               and m.healthy]
    if not allowed:
        raise RuntimeError("Нет разрешённого маршрута")
    return min(allowed, key=lambda m: m.price).name

print(route(models, "EU", 5000, True))  # B
