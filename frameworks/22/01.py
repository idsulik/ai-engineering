import asyncio
import os
from datetime import timedelta

from temporalio import activity, workflow
from temporalio.testing import WorkflowEnvironment
from temporalio.worker import Worker


@activity.defn
async def inspect_build(number: int) -> str:
    builds = {41: "ok", 42: "failed"}
    return builds.get(number, "unknown")


@workflow.defn
class Diagnosis:
    @workflow.run
    async def run(self, number: int) -> str:
        status = await workflow.execute_activity(
            inspect_build, number,
            start_to_close_timeout=timedelta(seconds=5),
        )
        return f"Сборка {number} → {status}"


async def main():
    async with await WorkflowEnvironment.start_local(
        dev_server_existing_path=os.getenv("TEMPORAL_CLI"),
    ) as env:
        async with Worker(
            env.client, task_queue="builds",
            workflows=[Diagnosis], activities=[inspect_build],
        ):
            result = await env.client.execute_workflow(
                Diagnosis.run, 42, id="build-42", task_queue="builds",
                execution_timeout=timedelta(seconds=30),
            )
            print(result)
            assert result == "Сборка 42 → failed"


if __name__ == "__main__":
    asyncio.run(main())
