import os
os.environ["PYDANTIC_AI_NO_BANNER"] = "1"
os.environ["PYDANTIC_AI_NO_VERSION_CHECK"] = "1"

from typing import Literal
from pydantic import BaseModel, ConfigDict, Field, ValidationError
from pydantic_ai import Agent
from pydantic_ai.models.test import TestModel

class Estimate(BaseModel):
    model_config = ConfigDict(extra="forbid", strict=True)
    job: Literal["lint", "tests"]
    minutes: int = Field(ge=1, le=60)

fixture = {"job": "tests", "minutes": 12}
model = TestModel(custom_output_args=fixture)
agent = Agent(model, output_type=Estimate)
result = agent.run_sync("Оцени, сколько минут займут тесты.")
assert isinstance(result.output, Estimate)
print(result.output.model_dump())
print("Секунды:", result.output.minutes * 60)

for invalid in [0, "12", 61]:
    try:
        Estimate.model_validate({"job": "tests", "minutes": invalid})
    except ValidationError as error:
        print(repr(invalid), error.errors()[0]["type"])
    else:
        raise AssertionError("Ожидалась ошибка")
