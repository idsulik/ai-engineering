# Как улучшить первые результаты
rows = [
    (0.97, "v2-rule", 180), (0.95, "v2-rule", 170),
    (0.92, "v2-exception", 120), (0.86, "background", 220)]
seen, left = set(), 350
for score, rule, size in rows:
    if rule in seen or size > left:
        continue
    seen.add(rule)
    left -= size
    print(rule, left)  # v2-rule 170, v2-exception 50
