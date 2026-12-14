# Как обучать небольшую часть модели
def layer(x):
    compressed = x[0] - x[1]
    correction = (3 * compressed, -2 * compressed)
    return [v + 0.5 * d for v, d in zip(x, correction)]

print(layer([2, 1]))  # [3.5, 0.0]
print(layer([2, 2]))  # [2.0, 2.0]
