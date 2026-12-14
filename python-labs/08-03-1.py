# Как уменьшить шум в комментариях
from collections import defaultdict

rows = [
    ("lint", 42, "order.py", "submit", "cart.user -> charge"),
    ("model", 47, "order.py", "submit", "cart.user -> charge"),
    ("lint", 48, "order.py", "submit", "cart.sum -> charge")]
groups = defaultdict(list)
for source, line, path, symbol, origin in rows:
    groups[(path, symbol, origin)].append((source, line))
assert len(groups) == 2
for key, evidence in groups.items():
    print(key, evidence)
