# Собираем контекст по бюджету
def pack(required, optional, budget):
    chosen = dict(required)
    left = budget - sum(chosen.values())
    if left < 0:
        raise ValueError("Обязательные данные не помещаются")
    for path, size in optional:
        if path not in chosen and size <= left:
            chosen[path] = size
            left -= size
    return list(chosen), left

print(pack({"test": 900, "round": 1400},
           [("full_log", 3600), ("caller", 1100), ("error", 550)],
           4000))
# (['test', 'round', 'caller', 'error'], 50)
