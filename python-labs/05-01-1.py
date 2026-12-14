# MCP — как соединить модель с инструментами
# Python 3. Проверка на стороне хоста
def prepare(name, args, allowed):
    if name != "build_status" or name not in allowed:
        raise PermissionError("Инструмент недоступен")
    if set(args) != {"number"}:
        raise ValueError("Ожидался только номер")
    n = args["number"]
    if type(n) is not int or n <= 0:
        raise ValueError("Нужен целый положительный номер")
    return {"name": name, "arguments": {"number": n}}

print(prepare("build_status", {"number": 42}, {"build_status"}))
