# План, проверка и исправление
deps = {
    "inventory": set(),
    "contract": {"inventory"},
    "orders": {"contract"},
    "reports": {"contract"},
    "integration": {"orders", "reports"},
}
def ready(done):
    return [s for s, needs in deps.items()
            if s not in done and needs <= done]

done = {"inventory", "contract"}
assert ready(done) == ["orders", "reports"]
done.add("orders")
assert ready(done) == ["reports"]
done.add("reports")
assert ready(done) == ["integration"]
