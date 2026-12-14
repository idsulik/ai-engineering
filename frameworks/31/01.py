steps = [("Код",6,0), ("CI",1,4), ("Ревью",1,12), ("Выпуск",0,2)]
active = sum(x for _, x, wait in steps)
waiting = sum(wait for _, x, wait in steps)
total = active + waiting
print(total, "часов", round(100*active/total,1), "% обработки")
print(max(steps, key=lambda row: row[2]))
print("После ускорения", total-6/2, total-12/2)
