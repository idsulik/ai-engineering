# Подсказка, поиск или дообучение
from math import log
def loss(correct_probs):
    return -sum(log(p) for p in correct_probs) / len(correct_probs)

before = [0.8, 0.1, 0.9]
after = [0.8, 0.6, 0.9]
print(round(loss(before), 3), round(loss(after), 3))
# 0.877 и 0.28
