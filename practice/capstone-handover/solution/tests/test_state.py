from unittest import TestCase
from tasks import search_state


class SearchStateTests(TestCase):
    def test_filtered_state(self):
        self.assertEqual(search_state(["Buy milk", "Book train", "Read book"], "book"),
                         {"visible": ["Book train", "Read book"], "message": ""})

    def test_clear_restores_order(self):
        tasks = ["Buy milk", "Book train", "Read book"]
        self.assertEqual(search_state(tasks, ""), {"visible": tasks, "message": ""})

    def test_no_match_does_not_delete_tasks(self):
        tasks = ["Buy milk", "Book train", "Read book"]
        self.assertEqual(search_state(tasks, "xyz"),
                         {"visible": [], "message": "No matching tasks"})
        self.assertEqual(tasks, ["Buy milk", "Book train", "Read book"])

    def test_empty_state_is_not_search_failure(self):
        self.assertEqual(search_state([], "xyz"), {"visible": [], "message": "No tasks yet"})
