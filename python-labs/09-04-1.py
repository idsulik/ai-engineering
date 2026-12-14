# Как пережить отказ провайдера
capacity, rate = 10, 2
stock, last = capacity, 0
for now, requested in [(0, 18), (0.5, 1), (60, 12)]:
    stock = min(capacity, stock + (now-last)*rate)
    accepted = min(requested, int(stock))
    stock -= accepted
    last = now
    print(now, accepted, requested-accepted)
# принято 10, 1, 10. Отклонённые запросы не сохраняются.
