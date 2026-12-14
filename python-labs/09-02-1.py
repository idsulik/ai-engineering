# Первый токен, скорость и стоимость
from decimal import Decimal as D

def usd(total_in, cached, output):
    if not (0 <= cached <= total_in and output >= 0):
        raise ValueError("Неверные счётчики токенов")
    value = (total_in - cached)*D("2") + cached*D("0.5")
    return (value + output*D("8")) / D("1000000")

print(usd(3000, 0, 500))     # 0.01
print(usd(3000, 2000, 500))  # 0.007
