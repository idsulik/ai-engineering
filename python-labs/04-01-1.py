# Выбор помощника для кода
# retry.py
def can_retry(attempts, limit):
    return attempts <= limit

# Открытая проверка
assert can_retry(2, 3)

# Независимые проверки в отдельном окружении
assert not can_retry(3, 3)  # исходная версия здесь падает
assert not can_retry(4, 3)
assert not can_retry(0, 0)
