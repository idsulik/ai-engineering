import os
os.environ["DEEPEVAL_TELEMETRY_OPT_OUT"] = "YES"
os.environ["DEEPEVAL_UPDATE_WARNING_OPT_OUT"] = "YES"
from deepeval.test_case import LLMTestCase

from deepeval.metrics import BaseMetric

class Labels(BaseMetric):
    threshold = .7
    def measure(self, test_case, *args, **kwargs):
        def tags(s):
            return {t.strip().casefold() for t in s.split(",") if t.strip()}
        got = tags(test_case.actual_output)
        want = tags(test_case.expected_output)
        n = len(got)+len(want)
        self.score = 2*len(got & want)/n if n else 0
        self.reason = f"Совпало {len(got & want)} из {len(want)}"
        return self.score

    async def a_measure(self, test_case, *args, **kwargs):
        return self.measure(test_case)

case = LLMTestCase(input="Где оплаченный заказ?",
    expected_output="оплата, доставка", actual_output="доставка")
m = Labels()
print(round(m.measure(case),3), m.reason, m.is_successful())
assert not m.is_successful()
