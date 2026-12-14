# Первый агент без фреймворка
builds = {17: "failed"}
tools = {"status": builds.get, "log": {17: "test_tax"}.get}

def decide(history):
    if not history:
        return "status", 17
    name, result = history[-1]
    if name == "status" and result == "failed":
        return "log", 17
    return "finish", result

history = []
for step in range(4):
    name, arg = decide(history)
    if name == "finish":
        print("Итог:", arg)
        break
    if name not in tools or type(arg) is not int or arg not in builds:
        raise ValueError("Недопустимый вызов")
    history.append((name, tools[name](arg)))
    print(history[-1])
else:
    raise RuntimeError("Лимит шагов")
