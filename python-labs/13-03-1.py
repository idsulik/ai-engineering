# От локального запуска к сервису
from math import ceil

def drain_seconds(incoming, capacity, startup_s, copies):
    backlog = max(0, incoming - capacity) * startup_s
    extra = copies * capacity - incoming
    if not backlog:
        return 0
    return ceil(backlog / extra) if extra > 0 else float("inf")

print(drain_seconds(10, 6, 90, 2))  # 180 после запуска
