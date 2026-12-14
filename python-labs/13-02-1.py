# Как сервер обслуживает несколько диалогов
from math import ceil
def allocation(lengths, page=16):
    pages = sum(ceil(n / page) for n in lengths)
    slack = pages * page - sum(lengths)
    return pages, slack

print(allocation([15, 16, 33]))     # 5 страниц, 16 свободных позиций
print(allocation([15, 16, 33], 8))  # 9 страниц, 8 свободных позиций
