# Среда исполнения и пределы автономии
import sqlite3

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE budget (id INTEGER PRIMARY KEY, left_cents INTEGER)")
db.execute("INSERT INTO budget VALUES (1, 180)")

def reserve(amount):
    if type(amount) is not int or amount <= 0:
        raise ValueError("Нужна положительная сумма")
    with db:
        changed = db.execute(
            "UPDATE budget SET left_cents=left_cents-? "
            "WHERE id=1 AND left_cents>=?", (amount, amount))
        return changed.rowcount == 1

assert reserve(110)
assert not reserve(110)
print(db.execute("SELECT left_cents FROM budget").fetchone()[0])  # 70
