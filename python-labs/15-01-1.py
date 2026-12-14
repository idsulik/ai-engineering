# Как организовать пилот
def slots(limit, spent, reserved, max_price):
    if max_price <= 0:
        raise ValueError("Нужна положительная цена")
    return max(0, limit - spent - reserved) // max_price

# Лимит 2000 €, потрачено 800 €, в резерве 120 €.
print(slots(200000, 80000, 12000, 150))  # 720
