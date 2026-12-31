from unittest import TestCase

from lint_text import issues


class RussianTextTests(TestCase):
    def test_dictionary(self):
        self.assertEqual(list(issues("Дайвинчик и Баду. Всё идёт хорошо.")), [])
        self.assertIn("свидданий", next(issues("Книга для свидданий."))[1])

    def test_mixed_alphabets(self):
        self.assertIn("латиница", next(issues("свидaние"))[1])

    def test_punctuation_and_repetition(self):
        for text in ("Да да", "Привет , мир", "Слово  здесь", "Мы - друзья", "«Да", "Да»"):
            with self.subTest(text=text):
                self.assertTrue(list(issues(text)))

    def test_link_text_and_line_numbers(self):
        lines = "Привет!\n[свиддание](https://example.com/опечаттка)."
        self.assertEqual(list(issues(lines)), [(2, "проверь написание — свиддание")])

    def test_code_and_urls(self):
        source = "Смотри [текст](https://example.com/опечаттка).\n`опечаттка`\n~~~sh\nопечаттка\n~~~"
        self.assertEqual(list(issues(source)), [])

    def test_after_fence(self):
        self.assertEqual(next(issues("```\nтекст\n```\nда да"))[0], 4)
