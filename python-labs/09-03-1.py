# Как заметить ухудшение качества
a = dict(prompt="v4", model="M1", index="d12", grader="g2")
b = dict(prompt="v4", model="M2", index="d13", grader="g2")
print([k for k in a if a[k] != b[k]])  # model, index
for model in ["M1", "M2"]:
    for index in ["d12", "d13"]:
        print(dict(a, model=model, index=index))
