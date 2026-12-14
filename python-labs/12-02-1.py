# Панель измерений для команды
from statistics import median
from math import ceil
minutes = [10, 12, 14, 14, 17, 18, 19, 20, 45, 600]
p95 = sorted(minutes)[ceil(0.95 * len(minutes)) - 1]
print(median(minutes), p95)  # 17.5, 600
