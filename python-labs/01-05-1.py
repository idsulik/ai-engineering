# Окно контекста, поток и два кэша
import json

events = [
    ("a", '{"id":', False),
    ("b", '{"id": 8}', True),
    ("a", ' 17}', True),
]
pending = {}
for call_id, piece, done in events:
    pending[call_id] = pending.get(call_id, "") + piece
    if done:
        args = json.loads(pending.pop(call_id))
        print(call_id, args)  # сначала b, затем a
if pending:
    raise RuntimeError("Незавершённый поток")
