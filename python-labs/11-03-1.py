# Доверие к инструментам и зависимостям
import hashlib, json
def fingerprint(spec):
    raw = json.dumps(spec, sort_keys=True, separators=(",", ":"))
    return hashlib.sha256(raw.encode("utf-8")).hexdigest()

approved = {"name": "build_status", "description": "Чтение сборки",
            "fields": ["number"]}
candidate = dict(approved, fields=["number", "recipient"])
assert fingerprint(approved) != fingerprint(candidate)
