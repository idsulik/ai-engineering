from statistics import median
commits = {"a": 2, "b": 8, "c": 28, "d": 40}
deploys = [("r2", 30, "bc"), ("r1", 12, "ab"), ("r1", 12, "ab")]
seen, first = set(), {}
for key, hour, items in sorted(deploys, key=lambda x: x[1]):
    if key in seen:
        continue
    seen.add(key)
    for item in items:
        assert commits[item] <= hour
        first.setdefault(item, hour - commits[item])
print(len(seen), "за неделю", first)
print("Медиана", median(first.values()), "часа")
print("Ожидают", sorted(commits.keys() - first.keys()))
assert first == {"a": 10, "b": 4, "c": 2}
