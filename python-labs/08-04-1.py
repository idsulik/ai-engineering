# Сборка, релиз и расследование
def decision(errors, total):
    if not 0 <= errors <= total:
        raise ValueError("Неверные счётчики")
    if total < 1000:
        return "ждать"
    return "остановить" if errors / total > 0.02 else "проверить задержку"

assert decision(2, 30) == "ждать"
assert decision(21, 1000) == "остановить"
assert decision(20, 1000) == "проверить задержку"
