def mix(a, b, share):
    assert 0 <= share <= 1
    return round(a*share+b*(1-share), 2)
print(mix(4.5, 2.5, .1))
print(mix(4.3, 2.3, .9))
print(mix(4.3, 2.3, .1))
