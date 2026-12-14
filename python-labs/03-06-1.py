# Выбор фреймворка под задачу
transitions = {
    ("draft", "ready"): "test",
    ("test", "passed"): "waiting",
    ("test", "failed"): "draft",
    ("waiting", "rejected"): "draft",
    ("waiting", "approved"): "publish",
    ("publish", "confirmed"): "done",
}
state = "draft"
for event in ["ready", "failed", "ready", "passed", "approved"]:
    state = transitions[(state, event)]
    print(state)
assert state == "publish"
# "approved" из "draft" не имеет допустимого перехода.
