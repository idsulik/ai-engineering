events = [
    ("A", False, False), ("B", True, False),
    ("C", False, True), ("D", False, True),
]
incident = {"B": (15, 52)}
failed = {k for k, bad, _ in events if bad}
rework = {k for k, _, hot in events if hot}
assert failed == incident.keys()
for group in [failed, rework]:
    print(sorted(group), f"{len(group)/len(events):.0%}")
for key, (start, end) in incident.items():
    assert end >= start
    print(key, end-start, "минут")
