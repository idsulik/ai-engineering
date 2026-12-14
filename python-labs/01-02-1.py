# Как устроен токенизатор BPE
print(list("A".encode("utf-8")))    # [65]
print(list("к".encode("utf-8")))    # [208, 186]
print(list("кот".encode("utf-8")))  # [208, 186, 208, 190, 209, 130]
