"""Локальный тренажёр. Политика получает условие, исходный оператор и историю действий."""
import argparse
import json
import operator
import sys
import time
from pathlib import Path
from statistics import mean

# Разрешённые патчи и их семантика. Строки с кодом только для показа.
OPS = {"<": operator.lt, "<=": operator.le, ">": operator.gt,
       ">=": operator.ge, "==": operator.eq, "!=": operator.ne}

# Имя, условие, исходный оператор, примеры (x, ожидаемый ответ).
# В каждой функции нужно исправить одну строку return x OP 10.
TASKS = [
    ("quota", "Превышена ли квота в 10 запросов?", ">=", [(10, False), (11, True)]),
    ("discount", "От 10 товаров включительно полагается скидка.", ">", [(9, False), (10, True)]),
    ("alarm", "Осталось меньше 10 мест.", ">", [(9, True), (11, False), (10, False)]),
    ("batch", "В партии ровно 10 экземпляров.", "<=", [(9, False), (10, True), (11, False)]),
    ("drift", "Есть отклонение от нормы в 10 единиц.", "==", [(10, False), (9, True), (11, True)]),
    ("limit", "Допускается не больше 10 попыток.", "<", [(8, True), (11, False)]),
]

# Независимый эталон повторяет требования без участия политики.
# Для limit публичных примеров намеренно недостаточно.
ORACLES = {
    "quota": lambda x: x > 10, "discount": lambda x: x >= 10,
    "alarm": lambda x: x < 10, "batch": lambda x: x == 10,
    "drift": lambda x: x != 10, "limit": lambda x: x <= 10,
}


def grade(name, patch):
    if patch not in OPS:
        return False
    return all(OPS[patch](x, 10) == ORACLES[name](x) for x in range(31))


def decide(strategy, issue, original, history):
    """Точка расширения. Возвращает название действия и оператор."""
    if strategy == "граница":
        # Правдоподобная первая гипотеза без запуска тестов.
        pair = {"<": "<=", "<=": "<", ">": ">=", ">=": ">", "==": "!=", "!=": "=="}
        return "submit", pair[original]
    if strategy != "перебор":
        raise ValueError("Неизвестная стратегия")
    if history and history[-1]["passed"]:
        return "submit", history[-1]["op"]
    used = {event["op"] for event in history}
    for op in OPS:
        if op not in used:
            return "test", op
    return "stop", None


def run(task, strategy, budget=7):
    name, issue, original, examples = task
    started = time.perf_counter()
    history = []
    patch = None
    status = "лимит"
    while len(history) < budget:
        action, op = decide(strategy, issue, original, tuple(e.copy() for e in history))
        if action == "stop":
            status = "нет решения"
            break
        if action not in ("test", "submit") or op not in OPS:
            status = "отклонено"
            break
        event = {"action": action, "op": op}
        history.append(event)
        if action == "submit":
            patch = op
            status = "сдано"
            break
        event["passed"] = all(OPS[op](x, 10) == expected for x, expected in examples)
    elapsed = time.perf_counter() - started
    return {"task": name, "strategy": strategy, "status": status, "original": original,
            "patch": patch, "steps": len(history), "ms": round(elapsed * 1000, 4),
            "trace": history, "success": grade(name, patch)}


def metrics(rows):
    wins = sum(r["success"] for r in rows)
    spent = sum(r["steps"] for r in rows)
    return {"rate": wins / len(rows), "steps": spent / len(rows),
            "per_success": spent / wins if wins else None, "ms": mean(r["ms"] for r in rows)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--budget", type=int, default=7, help="лимит действий на задачу")
    parser.add_argument("--task", choices=[t[0] for t in TASKS], help="только одна задача")
    parser.add_argument("--trace", type=Path, help="создать новый файл JSONL с трассами")
    args = parser.parse_args()
    if args.budget < 1:
        parser.error("Нужен положительный бюджет")
    rows = []
    for strategy in ("граница", "перебор"):
        print("\nСтратегия «%s»" % strategy)
        results = []
        for task in TASKS:
            if args.task and args.task != task[0]:
                continue
            r = run(task, strategy, args.budget)
            results.append(r)
            mark = "успех" if r["success"] else "неудача"
            print(f"{r['task']:10} {r['original']:2} → {r['patch'] or '—':2}  {mark:8}"
                  f"  шагов {r['steps']}  {r['status']}")
            if args.task:
                print(task[1], "Примеры", task[3])
                for e in r["trace"]:
                    print("  ", e)
        rows.extend(results)
        m = metrics(results)
        cost = "—" if m["per_success"] is None else "%.2f" % m["per_success"]
        print(f"Успех {m['rate']:.1%} · шагов на задачу {m['steps']:.2f}"
              f" · цена успеха {cost} · среднее время {m['ms']:.4f} мс")
    if args.trace:
        try:
            with args.trace.open("x", encoding="utf-8") as out:
                for r in rows:
                    print(json.dumps(r, ensure_ascii=False), file=out)
        except OSError as err:
            print("Не удалось создать файл:", err, file=sys.stderr)
            return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
