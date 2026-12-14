# Почему код пишется вдесятеро быстрее, а релиз почти не ускорился
hours = dict(research=20, coding=30, tests=20, review=15, other=15)
speed = dict(research=2, coding=10, tests=2)
after = sum(h / speed.get(stage, 1)
            for stage, h in hours.items())
print(after, round(sum(hours.values()) / after, 2))  # 53, 1.89
