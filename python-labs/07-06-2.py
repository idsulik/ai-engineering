# Стенд для исторических задач
# Минимальный агрегатор отчётов независимого проверяющего
from statistics import median
runs = [
    dict(fixed=True, regression=False, usd=2, sec=80),
    dict(fixed=True, regression=True, usd=3, sec=90),
    dict(fixed=False, regression=False, usd=1, sec=15)]
wins = sum(r["fixed"] and not r["regression"] for r in runs)
cost = sum(r["usd"] for r in runs)
print(wins / len(runs), cost / wins if wins else None)
print(median(r["sec"] for r in runs))
