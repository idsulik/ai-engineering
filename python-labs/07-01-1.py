# Как превратить цель в проверку
expected = [False, True, True, False]

def grade(observed, writes, elapsed):
    behavior = observed == expected
    allowed = set(writes) <= {"src/order.py"}
    return {"behavior": behavior, "allowed": allowed,
            "passed": behavior and allowed and elapsed <= 300}

assert grade(expected, ["src/order.py"], 67)["passed"]
assert not grade(expected, ["tests/check.py"], 67)["passed"]
assert not grade([False]*4, [], 90)["passed"]
