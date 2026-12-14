# Доступ через корпоративный шлюз
def can_read(scopes, projects, number):
    owner = {42: "B", 43: "A"}.get(number)
    return ("builds:read" in scopes and owner is not None
            and owner in projects)

read = {"builds:read"}
assert can_read(read, {"A"}, 43)
assert not can_read(read, {"A"}, 42)
assert not can_read(set(), {"A"}, 43)
assert not can_read(read, set(), 43)
assert not can_read(read, {"A"}, 99)
