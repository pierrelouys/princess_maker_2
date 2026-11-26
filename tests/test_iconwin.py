import unittest

from tools.iconwincheck import window, row_places, icon_record


class TestIconWin(unittest.TestCase):
    def test_window_size_of_the_equip_screen(self):
        # MAINLOOP *SHOW_EQUIP: IGRP_CNT=2, IGRP_X=2, IGRP_Y=70 (weapon and armour)
        self.assertEqual(window(2, 70, 2), (2, 70, 26, 88))
        # the other call site, IGRP_X=52, IGRP_Y=290: 290 + 88 = 378 still fits the 400 line screen
        self.assertEqual(window(52, 290, 2), (52, 290, 26, 88))

    def test_rows(self):
        r0, r1 = row_places(2, 70, 0), row_places(2, 70, 1)
        self.assertEqual(r0["label"], (3, 80))
        self.assertEqual(r0["icon"], (7, 80))
        self.assertEqual(r0["name"], (11, 80))
        self.assertEqual(r0["text"], (11, 98))
        self.assertEqual(r1["label"], (3, 116))      # 36 pixels per row

    def test_row_count_is_clamped(self):
        self.assertEqual(window(0, 0, -3)[3], 16)
        self.assertEqual(window(0, 0, 99)[3], 36 * 10 + 16)

    def test_icon_numbers(self):
        self.assertIsNone(icon_record(0))
        self.assertEqual(icon_record(1), 0)
        self.assertEqual(icon_record(87), 86)
        self.assertIsNone(icon_record(88))           # ICON88 bank is not in the data set
        self.assertIsNone(icon_record(97))
        self.assertEqual(icon_record(98), 87)
        self.assertEqual(icon_record(11), 10)        # EVNT029: 11 = leather armour


if __name__ == "__main__":
    unittest.main()
