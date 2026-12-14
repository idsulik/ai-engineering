# Память между задачами
from hashlib import sha256

def digest(content):
    return sha256(content.encode()).hexdigest()

before = '{"scripts":{"build":"vite build"}}'
after = '{"scripts":{"build":"webpack"}}'
record = {"scope": "repo/web", "hash": digest(before),
          "command": "npm run build"}

def recall(scope, content, allowed):
    if not allowed or scope != record["scope"]:
        return None
    if digest(content) != record["hash"]:
        return None
    return record["command"]

assert recall("repo/web", before, True) == "npm run build"
assert recall("repo/web", after, True) is None
assert recall("repo/api", before, True) is None
