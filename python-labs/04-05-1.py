# От спецификации к тесту и исправлению
def final_price(price, discount):
    return round(price * (100 - discount) / 100)

print(final_price(105, 10))  # 94
assert final_price(105, 10) == 95  # ожидаем падение
