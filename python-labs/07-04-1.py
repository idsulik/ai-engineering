# Как проверить самого оценщика
expert = [0,0,0,0,1,1,1,1,1,1]
judge  = [0,0,1,0,1,1,1,0,1,1]
pairs = list(zip(expert, judge))
print(sum(a == b for a,b in pairs) / len(pairs))  # 0.8
print(pairs.count((0,1)) / expert.count(0))       # 0.25
print(pairs.count((1,0)) / expert.count(1))       # 0.167…
