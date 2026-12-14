# Поместится ли модель в видеопамять
# Сколько ГиБ занимает KV для диалогов разной длины?
def kv_gib(lengths, layers=32, heads=8, dim=128,
           bytes_per_value=2):
    per_token = 2 * layers * heads * dim * bytes_per_value
    return per_token * sum(lengths) / 2**30

print(kv_gib([8192] * 4))             # 4.0
print(kv_gib([8192, 4096, 2048]))     # 1.75
print(kv_gib([8192] * 4, bytes_per_value=1))  # 2.0
