# От спецификации к тесту и исправлению
def final_price(price, discount):
    if type(price) is not int or type(discount) is not int:
        raise TypeError("Нужны целые значения")
    if price < 0 or not 0 <= discount <= 100:
        raise ValueError("Недопустимый диапазон")
    return (price * (100 - discount) + 50) // 100

assert final_price(105, 10) == 95
assert final_price(1, 51) == 0
assert final_price(1, 50) == 1
assert final_price(1, 49) == 1
assert final_price(100, 0) == 100
assert final_price(100, 100) == 0
