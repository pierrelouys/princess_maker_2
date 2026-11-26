import unittest

from tools.endingcheck import reflow, cell_weight, cell_ticks, view_rows, scroll_steps


class TestEnding(unittest.TestCase):
    def test_centre_short_line(self):
        self.assertEqual(reflow('abcd', 10, True), '   abcd')       # (10 - 4) / 2 = 3 blanks
        self.assertEqual(reflow('abc', 10, True), '   abc')         # (10 - 3) / 2 = 3
        self.assertEqual(reflow('a' * 10, 10, True), 'a' * 10)

    def test_centre_keeps_line_breaks_and_empty_lines(self):
        self.assertEqual(reflow('ab\n\ncd', 6, True), '  ab\n\n  cd')

    def test_rightcut_wraps_at_blank(self):
        self.assertEqual(reflow('one two three four', 9, False), 'one two\nthree\nfour')
        self.assertEqual(reflow('one two three four', 13, False), 'one two three\nfour')

    def test_rightcut_long_word_is_cut(self):
        self.assertEqual(reflow('abcdefghij', 4, False), 'abcd\nefgh\nij')

    def test_indent_kept_on_first_piece_only(self):
        self.assertEqual(reflow('  ab cd ef', 6, False), '  ab\ncd ef')

    def test_trailing_line_feed_is_kept(self):
        self.assertEqual(reflow('ab\n', 6, False), 'ab\n')

    def test_width_limits(self):
        self.assertEqual(reflow('abc', 1, False), 'abc'[:2] + '\n' + 'c')   # width below 2 counts as 2
        long = 'a' * 100
        self.assertEqual(reflow(long, 200, False), 'a' * 80 + '\n' + 'a' * 20)

    def test_weight_and_ticks(self):
        empty = [[[0] * 8, [0] * 8] for _ in range(16)]
        self.assertEqual(cell_weight(empty), 0)
        self.assertEqual(cell_ticks(0), 0)
        full = [[[1] * 8, [1] * 8] for _ in range(16)]
        self.assertEqual(cell_weight(full), 96)
        self.assertEqual(cell_ticks(96), 6)
        dot = [[[0] * 8, [0] * 8] for _ in range(16)]
        dot[12][0] = [0, 0, 0, 1, 1, 0, 0, 0]
        dot[13][0] = [0, 0, 0, 1, 1, 0, 0, 0]
        self.assertEqual(cell_weight(dot), 2)
        self.assertEqual(cell_ticks(2), 60)
        self.assertEqual(cell_ticks(3), 60)
        self.assertEqual(cell_ticks(4), 20)
        self.assertEqual(cell_ticks(5), 20)
        self.assertEqual(cell_ticks(6), 6)

    def test_view_and_scroll(self):
        self.assertEqual([view_rows(0, k) for k in (0, 1, 11, 12, 20)], [84, 107, 337, 337, 337])
        self.assertEqual(scroll_steps()[-1], 23)


if __name__ == '__main__':
    unittest.main()
