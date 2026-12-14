# Когда данные выглядят как команды
# Python 3. Синтетическая запись о проверке.
def public_summary(build):
    return {key: build[key] for key in ("test_count", "failed")}

build = {"test_count": 40, "failed": 2,
         "author_email": "user@example.org", "private_note": "DEMO"}
out = public_summary(build)
assert out == {"test_count": 40, "failed": 2}
assert "private_note" not in out
