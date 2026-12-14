# Случайность и бюджет рассуждений
from random import Random
from collections import Counter

rng = Random(42)
for t in (0.5, 1, 2):
    weights = [p**(1/t) for p in (0.6, 0.3, 0.1)]
    draws = rng.choices(["A", "B", "C"], weights=weights, k=10000)
    print(t, Counter(draws))
# При T = 0.5 веса равны 0.36, 0.09, 0.01.
# Доля A приблизится к 0.36/0.46, то есть 78%.
