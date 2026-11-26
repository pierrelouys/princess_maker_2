import unittest

from tools import dskselcheck as d


class TestDskSel(unittest.TestCase):
    def test_text_positions(self):
        self.assertEqual(d.row_xy(0), (24, 162))         # header row
        self.assertEqual(d.row_xy(1), (24, 182))
        self.assertEqual(d.row_xy(10), (24, 362))        # last slot, 362 + 16 stays above the last table line at 378
        self.assertEqual(d.row_xy(11), (392, 162))       # first side item
        self.assertEqual(d.row_xy(12), (392, 182))

    def test_date_text_is_15_characters(self):
        self.assertEqual(d.date_text(1200, 4, 2, 2), "1200/ 4/ 2(Tue)")
        self.assertEqual(d.date_text(1203, 12, 6, 30), "1203/12/30(Sat)")
        self.assertEqual(len(d.date_text(1200, 4, 2, 2)), 15)   # the 15 column clear of CLR_1LINE

    def test_number_text(self):
        self.assertEqual(d.number_text(5), "  5")
        self.assertEqual(d.number_text(10), " 10")

    def test_side_menu_height(self):
        self.assertEqual(d.side_height(1), 49)           # SCNSYUGO sets one line
        self.assertEqual(d.side_height(2), 69)           # the default; the saved area is 67 high (see dsksel.c)

    def test_pad_moves(self):
        self.assertEqual(d.move(1, d.UP, 1, 1), 1)
        self.assertEqual(d.move(1, d.DOWN, 1, 1), 2)
        self.assertEqual(d.move(10, d.DOWN, 1, 10), 11)  # on into the side menu
        self.assertEqual(d.move(11, d.DOWN, 1, 10), 11)  # one side line: stays
        self.assertEqual(d.move(4, d.RIGHT, 1, 4), 11)
        self.assertEqual(d.move(11, d.LEFT, 1, 4), 4)
        self.assertEqual(d.move(4, d.RIGHT, 0, 4), 4)    # no side menu: nowhere to go

    def test_table_lines(self):
        x1, x2, xs, ys, vy = d.table_lines()
        self.assertEqual((x1, x2), (20, 353))
        self.assertEqual(xs, [17, 60, 184, 353])
        self.assertEqual(len(ys), 12)                    # header + 10 rows = 11 cells = 12 lines
        self.assertEqual(ys[0], 158)
        self.assertEqual(ys[-1], 378)
        self.assertEqual(vy, (159, 380))

    def test_side_table(self):
        x1, x2, xs, ys, vy = d.table_lines(side=True, lines=1)
        self.assertEqual((x1, x2), (387, 491))
        self.assertEqual(ys, [159, 179])

    def test_cursor(self):
        self.assertEqual(d.cursor_box(1), (15, 176, 343, 24))
        self.assertEqual(d.cursor_box(11), (383, 156, 112, 24))

    def test_everything_fits_the_screen(self):
        x, y, w, h = d.WIN
        self.assertLessEqual(y + h, 400)
        self.assertLessEqual((x + w) * 8, d.SD_X * 8)    # the list does not run into the side menu
        self.assertLessEqual((d.SD_X + d.SD_XL) * 8, 640)


if __name__ == "__main__":
    unittest.main()
