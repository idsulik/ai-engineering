# Проверяемый ответ и вызов функции
def dispatch(call, allowed_ids, builds):
    if call.get("name") != "get_build":
        raise ValueError("Неизвестный инструмент")
    args = call.get("arguments")
    if type(args) is not dict or set(args) != {"id"}:
        raise ValueError("Неверные поля")
    n = args["id"]
    if type(n) is not int or n <= 0:
        raise ValueError("Нужен положительный целый номер")
    if n not in allowed_ids:
        raise PermissionError("Нет доступа")
    return {"call_id": call["call_id"], "id": n,
            "status": builds.get(n, "unknown")}

call = {"name": "get_build", "arguments": {"id": 17},
        "call_id": "c1"}
print(dispatch(call, {17}, {17: "failed"}))
