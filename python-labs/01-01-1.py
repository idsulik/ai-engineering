# Как модель выбирает следующий токен
from math import exp

def softmax(scores):
    largest = max(scores)
    weights = [exp(x - largest) for x in scores]
    total = sum(weights)
    return [w / total for w in weights]

cities = ["Рим", "Милан", "Турин"]
p = softmax([2, 1, 0])
for city, chance in zip(cities, p):
    print(city, f"{chance:.1%}")
# Рим 66.5%, Милан 24.5%, Турин 9.0%
