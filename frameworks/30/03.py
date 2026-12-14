def decide(hours, returned, tasks, score, responses):
    if tasks < 20 or responses < 5:
        return "нужны данные"
    if returned/tasks > .1 or score < 4:
        return "разобрать ухудшение"
    return "продолжить пилот" if hours <= 8 else "цель не достигнута"

for row in [(7,4,20,4,6), (7,1,20,4,2), (8,2,20,4,6)]:
    print(decide(*row))
