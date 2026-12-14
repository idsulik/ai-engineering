# Как доказать эффект пилота
def roi(hours, rate, useful, total_cost):
    value = hours * rate * useful
    return (value - total_cost) / total_cost

for share in (0.25, 0.5, 0.75, 1):
    print(share, f"{roi(100, 40, share, 2500):.0%}")
# -60%, -20%, 20%, 60%
