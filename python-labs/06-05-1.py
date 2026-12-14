# Поиск по коду и истории решений
import ast
source = """# def old_retry():
def retry_payment(status):
    return status == 'declined'

def submit(status):
    return retry_payment(status)
"""
tree = ast.parse(source)
for node in tree.body:
    if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)):
        print(node.name, node.lineno, node.end_lineno)
        print(ast.get_source_segment(source, node))
