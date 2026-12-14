# На каком шаге потеряно качество
truth = {"D1", "D2", "D3", "D4"}
reported = {"D2", "D4", "X"}
tp = len(truth & reported)
fp = len(reported - truth)
fn = len(truth - reported)
print(tp, fp, fn)  # 2, 1, 2
print(tp / len(reported) if reported else None)
print(tp / len(truth) if truth else None)
