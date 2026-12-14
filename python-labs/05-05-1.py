# От заявки до отчёта об инциденте
import sqlite3

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE samples(service, version, errors, requests)")
db.executemany("INSERT INTO samples VALUES(?,?,?,?)", [
    ("pay", "old", 90, 9000), ("pay", "new", 40, 1000)])
query = """SELECT version, 100.0*SUM(errors)/NULLIF(SUM(requests),0)
           FROM samples WHERE service=? GROUP BY version"""
for version, pct in db.execute(query, ("pay",)):
    print(version, pct)  # new 4.0, old 1.0
