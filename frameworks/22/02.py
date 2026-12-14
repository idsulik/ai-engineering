import asyncio
import os
from datetime import timedelta

from temporalio import activity, workflow
from temporalio.common import RetryPolicy
from temporalio.exceptions import ActivityError, ApplicationError
from temporalio.testing import WorkflowEnvironment
from temporalio.worker import Worker


@activity.defn
async def fetch_report(build: int) -> str:
    attempt = activity.info().attempt
    if build < 1:
        raise ApplicationError("Неверный номер", non_retryable=True)
    if attempt == 1:
        raise ApplicationError("Попробуйте позже", type="Busy")
    return f"Отчёт {build} получен с попытки {attempt}"


@workflow.defn
class Report:
    @workflow.run
    async def run(self, build: int) -> str:
        try:
            return await workflow.execute_activity(
                fetch_report, build,
                start_to_close_timeout=timedelta(seconds=3),
                schedule_to_close_timeout=timedelta(seconds=15),
                retry_policy=RetryPolicy(
                    initial_interval=timedelta(seconds=1),
                    backoff_coefficient=2.0,
                    maximum_attempts=3,
                ),
            )
        except ActivityError as error:
            cause = error.cause
            if isinstance(cause, ApplicationError) and cause.non_retryable:
                return "Проверьте входные данные"
            raise


async def main():
    async with await WorkflowEnvironment.start_local(
        dev_server_existing_path=os.getenv("TEMPORAL_CLI"),
    ) as env:
        async with Worker(
            env.client, task_queue="reports",
            workflows=[Report], activities=[fetch_report],
        ):
            for number in [42, -1]:
                result = await env.client.execute_workflow(
                    Report.run, number, id=f"report-{number}",
                    task_queue="reports",
                    execution_timeout=timedelta(seconds=30),
                )
                print(result)


if __name__ == "__main__":
    asyncio.run(main())
