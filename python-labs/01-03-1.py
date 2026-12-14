# Как работает внимание в трансформере
from math import exp, sqrt

q = [2, 0]
keys = [[1, 3], [0, 1], [0, -1]]
values = [[1, 0], [0, 1], [1, 1]]
scores = [sum(x*y for x, y in zip(q, k)) / sqrt(len(k))
          for k in keys]
z = [exp(s - max(scores)) for s in scores]
weights = [x/sum(z) for x in z]
out = [sum(w*v for w, v in zip(weights, column))
       for column in zip(*values)]
print([round(x, 3) for x in out])  # [0.836, 0.327]
