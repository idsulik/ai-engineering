# Восстановление после сбоя
import sqlite3

local = sqlite3.connect("lesson-job.db")
remote = sqlite3.connect("lesson-service.db")
local.execute("CREATE TABLE IF NOT EXISTS job (k TEXT PRIMARY KEY, result INTEGER)")
remote.execute("CREATE TABLE IF NOT EXISTS issue (id INTEGER PRIMARY KEY, k TEXT UNIQUE)")
key = "job42-step3"
with local:
    local.execute("INSERT OR IGNORE INTO job VALUES (?, NULL)", (key,))
with remote:
    created = remote.execute(
        "INSERT OR IGNORE INTO issue(k) VALUES (?)", (key,)).rowcount
if created:
    print("Ответ потерян. Запустите ещё раз.")
else:
    number = remote.execute(
        "SELECT id FROM issue WHERE k=?", (key,)).fetchone()[0]
    with local:
        local.execute("UPDATE job SET result=? WHERE k=?", (number, key))
    print("Подтверждена заявка", number)
print("Всего заявок", remote.execute("SELECT COUNT(*) FROM issue").fetchone()[0])
local.close()
remote.close()
