import os
os.environ["DEEPEVAL_TELEMETRY_OPT_OUT"] = "YES"
os.environ["DEEPEVAL_UPDATE_WARNING_OPT_OUT"] = "YES"
from deepeval.test_case import LLMTestCase

truth = {"pay":"оплата","box":"доставка","date":"доставка"}
def passed(outputs):
    if outputs.keys() != truth.keys():
        raise ValueError("Разные наборы")
    cases = {k: LLMTestCase(input=k, actual_output=outputs[k],
                            expected_output=v) for k,v in truth.items()}
    return {k for k,c in cases.items() if c.actual_output==c.expected_output}
old = passed(dict.fromkeys(truth, "оплата"))
new = passed(dict.fromkeys(truth, "доставка"))
lost = (old-new) & {"pay"}
allowed = len(new)>=len(old) and not lost
print(len(old),len(new),sorted(lost),allowed)
assert not allowed
