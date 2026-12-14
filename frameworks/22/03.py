import asyncio
import os
from datetime import timedelta

from temporalio import workflow
from temporalio.testing import WorkflowEnvironment
from temporalio.worker import Worker


@workflow.defn
class Review:
    def __init__(self):
        self.approved: bool | None = None

    @workflow.signal
    def decide(self, value: bool):
        if self.approved is None:
            self.approved = value

    @workflow.query
    def status(self) -> str:
        return "ожидание" if self.approved is None else "решение получено"

    @workflow.run
    async def run(self, patch: str) -> str:
        try:
            await workflow.wait_condition(
                lambda: self.approved is not None,
                timeout=timedelta(seconds=15),
            )
        except asyncio.TimeoutError:
            return "Время вышло"
        return f"К проверке: {patch}" if self.approved else "Отклонено"


async def main():
    async with await WorkflowEnvironment.start_local(
        dev_server_existing_path=os.getenv("TEMPORAL_CLI"),
    ) as env:
        client = env.client
        queue = "reviews"
        async with Worker(client, task_queue=queue, workflows=[Review]):
            handle = await client.start_workflow(
                Review.run, "patch-42", id="review-42", task_queue=queue,
                execution_timeout=timedelta(seconds=45),
            )
            print(await handle.query(Review.status))

        # Здесь первый Worker уже остановлен, сервер продолжает работу.
        saved = client.get_workflow_handle("review-42")
        await saved.signal(Review.decide, True)
        async with Worker(client, task_queue=queue, workflows=[Review]):
            result = await saved.result()
            print(result)
            assert result == "К проверке: patch-42"


if __name__ == "__main__":
    asyncio.run(main())
