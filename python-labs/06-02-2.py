# Векторы, слова и гибридный поиск
from collections import Counter
scores = Counter()
for ranking in (["A", "B"], ["C", "B"]):
    for rank, doc in enumerate(ranking, 1):
        scores[doc] += 1 / (60 + rank)
print(scores.most_common())
