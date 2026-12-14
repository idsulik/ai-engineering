# Векторы, слова и гибридный поиск
from math import sqrt

def cosine(a, b):
    if len(a) != len(b):
        raise ValueError("Разные размерности")
    norm = lambda v: sqrt(sum(x*x for x in v))
    den = norm(a) * norm(b)
    if not den:
        raise ValueError("У нулевого вектора нет направления")
    return sum(x*y for x,y in zip(a,b)) / den

for v in [(3,4), (30,40), (0,1), (-1,0)]:
    print(v, cosine((1,0), v))  # 0.6, 0.6, 0.0, -1.0
