# От заявки до запроса на слияние
import ast

source = """old(x)
note = 'old(y)'
other.old(z)
old(x, y)
"""
tree = ast.parse(source)
for node in ast.walk(tree):
    if (isinstance(node, ast.Call)
            and isinstance(node.func, ast.Name)
            and node.func.id == "old"
            and len(node.args) == 1
            and not isinstance(node.args[0], ast.Starred)
            and not node.keywords):
        print(node.lineno, ast.get_source_segment(source, node))
# 1 old(x)
