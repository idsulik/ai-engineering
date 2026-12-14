# Песочница для кода и проверка прав
# Python 3
def allowed(role, repos, repo, env, action):
    if repo not in repos or env != "sandbox":
        return False
    rights = {"reader": {"read"},
              "author": {"read", "edit_copy", "run_tests"}}
    return action in rights.get(role, set())

author = ("author", {"orders"}, "orders")
assert allowed(*author, "sandbox", "run_tests")
assert not allowed(*author, "production", "run_tests")
assert not allowed(*author, "sandbox", "publish")
