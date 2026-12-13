from unittest import TestCase
from tasks import find_tasks


class FindTasksTests(TestCase):
    def test_case_insensitive(self):
        self.assertEqual(find_tasks(["Pay rent", "Call team"], "RENT"), ["Pay rent"])

    def test_empty_query_returns_all(self):
        tasks = ["Pay rent", "Call team"]
        self.assertEqual(find_tasks(tasks, ""), tasks)
