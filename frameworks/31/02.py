from statistics import mean
from random import Random
pairs = [(30,22), (20,22), (35,31), (40,30), (15,20)]
delta = [base-ai for base,ai in pairs]
rng = Random(42)
samples = sorted(mean(rng.choices(delta,k=len(delta))) for _ in range(5000))
print(delta, mean(delta), sum(x>0 for x in delta))
print(samples[125], samples[4874])
