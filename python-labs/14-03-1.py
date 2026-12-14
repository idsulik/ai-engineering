# Как учиться на предпочтениях и проверках
from math import log, log1p, exp
def pair_loss(good, bad, ref_good, ref_bad, beta=1):
    margin = log(good / bad) - log(ref_good / ref_bad)
    return log1p(exp(-beta * margin))

print(round(pair_loss(.1, .2, .1, .2), 3))  # 0.693
print(round(pair_loss(.2, .2, .1, .2), 3))  # 0.405
