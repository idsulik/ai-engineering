# От требования к проверяемому изменению
orders = {}
def submit(user, key, cart):
    pair = user, key
    if pair in orders:
        old_cart, number = orders[pair]
        if old_cart != cart:
            raise ValueError("Конфликт содержимого")
        return number
    number = len(orders) + 1
    orders[pair] = cart, number
    return number

assert submit("A", "k1", ("tea",)) == 1
assert submit("A", "k1", ("tea",)) == 1
assert submit("A", "k2", ("tea",)) == 2
assert submit("B", "k1", ("tea",)) == 3
