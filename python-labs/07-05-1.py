# Эксперимент без самообмана
from math import sqrt
a, b = 72/100, 78/100
se = sqrt(a*(1-a)/100 + b*(1-b)/100)
diff = b - a
lo, hi = diff - 1.96*se, diff + 1.96*se
print(round(se, 3))                     # 0.061
print(round(100*lo, 1), round(100*hi, 1))  # -6.0 18.0
