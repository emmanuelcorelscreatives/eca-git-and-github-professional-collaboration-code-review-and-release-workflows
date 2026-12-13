from unittest import TestCase
from tasks import find_tasks


class FindTasksTests(TestCase):
    def test_case_insensitive(self):
        self.assertEqual(find_tasks(["Pay rent", "Call team"], "RENT"), ["Pay rent"])

    def test_empty_query_returns_all(self):
        tasks = ["Pay rent", "Call team"]
        self.assertEqual(find_tasks(tasks, ""), tasks)

    def test_surrounding_spaces(self):
        self.assertEqual(find_tasks(["Pay rent", "Call team"], "  RENT "), ["Pay rent"])

    def test_planned_inputs_preserve_order_and_data(self):
        tasks = ["Buy milk", "Book train", "Read book"]
        original = tasks.copy()
        self.assertEqual(find_tasks(tasks, "  BOOK  "), ["Book train", "Read book"])
        self.assertEqual(find_tasks(tasks, "   "), original)
        self.assertEqual(find_tasks(tasks, "xyz"), [])
        self.assertEqual(tasks, original)

    def test_unicode_casefold(self):
        self.assertEqual(find_tasks(["Read Straße guide"], "STRASSE"), ["Read Straße guide"])
