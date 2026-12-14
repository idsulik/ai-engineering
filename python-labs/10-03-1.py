# Когда окупается собственная инфраструктура
from math import ceil
for tasks in [50000, 80000, 81000, 100000, 160000]:
    servers = ceil(tasks / 80000)
    own = servers * 3000 + 0.01 * tasks
    external = 0.04 * tasks
    print(tasks, servers, own, external)
