# Одна удача или стабильная работа
from math import comb
def passes(n, c, k):
    assert 0 <= c <= n and 1 <= k <= n
    total = comb(n, k)
    return 1 - comb(n-c, k)/total, comb(c, k)/total

print(passes(5, 3, 2))
