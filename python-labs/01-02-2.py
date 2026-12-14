# Как устроен токенизатор BPE
from collections import Counter

def merge(parts, pair):
    out, i = [], 0
    while i < len(parts):
        if tuple(parts[i:i+2]) == pair:
            out.append("".join(pair))
            i += 2
        else:
            out.append(parts[i])
            i += 1
    return out

words = [list(w) for w in "кот кот кот код".split()]
rules = []
for _ in range(2):
    counts = Counter(p for w in words for p in zip(w, w[1:]))
    if not counts:
        break
    pair = counts.most_common(1)[0][0]
    rules.append(pair)
    words = [merge(w, pair) for w in words]
    print(dict(counts), words)

parts = list("котокод")
for pair in rules:
    parts = merge(parts, pair)
assert parts == ["кот", "о", "ко", "д"]
print(parts)
