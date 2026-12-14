import os
os.environ["DEEPEVAL_TELEMETRY_OPT_OUT"] = "YES"
os.environ["DEEPEVAL_UPDATE_WARNING_OPT_OUT"] = "YES"
from deepeval.test_case import LLMTestCase

rows = [("Два платежа", "оплата", " Оплата "),
        ("Где посылка?", "доставка", "оплата"),
        ("Срок доставки", "доставка", "это доставка")]
cases = [LLMTestCase(input=q, expected_output=e, actual_output=a)
         for q,e,a in rows]
norm = lambda s: s.strip().casefold()
results = [norm(c.actual_output)==norm(c.expected_output) for c in cases]
print(results)
assert results == [True, False, False]
