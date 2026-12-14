# Как выбрать модель для своей задачи
from math import ceil

runs = [(1.1, 0.02, True), (2.4, 0.03, True),
        (4.0, 0.07, False), (1.3, 0.02, True),
        (1.2, 0.02, True)]
times = sorted(t for t, cost, ok in runs)
solved = sum(ok for t, cost, ok in runs)
spent = sum(cost for t, cost, ok in runs)
print("p95, с", times[ceil(0.95 * len(times)) - 1])
print("Цена успеха", spent / solved if solved else None)
# 4.0 с и 0.04 за успех
