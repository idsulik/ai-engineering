import unittest
from unittest.mock import patch
import agent


class Checks(unittest.TestCase):
    def test_exactly_one_valid_patch(self):
        for name, _, original, _ in agent.TASKS:
            self.assertFalse(agent.grade(name, original))
            self.assertEqual(sum(agent.grade(name, op) for op in agent.OPS), 1)

    def test_baselines(self):
        for strategy, wins in [("граница", 4), ("перебор", 5)]:
            rows = [agent.run(t, strategy) for t in agent.TASKS]
            self.assertEqual(sum(r["success"] for r in rows), wins)

    def test_gap(self):
        r = agent.run(agent.TASKS[-1], "перебор")
        self.assertTrue(r["trace"][0]["passed"])
        self.assertFalse(r["success"])

    def test_budget(self):
        rows = [agent.run(t, "перебор", 1) for t in agent.TASKS]
        self.assertTrue(all(r["steps"] == 1 and r["status"] == "лимит" for r in rows))
        self.assertIsNone(agent.metrics(rows)["per_success"])

    def test_unknown_patch(self):
        with patch.object(agent, "decide", return_value=("submit", "???")):
            r = agent.run(agent.TASKS[0], "граница")
            self.assertEqual(r["status"], "отклонено")
            self.assertFalse(r["success"])


if __name__ == "__main__":
    unittest.main()
