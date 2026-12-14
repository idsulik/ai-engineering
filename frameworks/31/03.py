def scenario(n, share):
    value = n * (10-2)/60 * 60 * share
    cost = 600 + n
    return round(value-cost,2), round(100*(value-cost)/cost,1)

for share in [.25,.5,.75]:
    print(share, scenario(200,share))
assert scenario(200,.5) == (0,0)
