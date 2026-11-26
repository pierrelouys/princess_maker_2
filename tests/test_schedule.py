import unittest

from tools.schedcheck import (day_to_locate, schedule_days, draws_days, number_digits, icon_record, icon_span,
                              DAY_X0, DAY_Y0)


class TestSchedule(unittest.TestCase):
    def test_grid_position(self):
        # first of the month on a Wednesday (3): column 3, row 0
        self.assertEqual(day_to_locate(1, 1, 3), (3 * 4 + DAY_X0, DAY_Y0))
        # Sunday of the next week: column 0, row 1
        self.assertEqual(day_to_locate(5, 1, 3), (DAY_X0, DAY_Y0 + 32))
        self.assertEqual(day_to_locate(31, 1, 0), (2 * 4 + DAY_X0, 4 * 32 + DAY_Y0))

    def test_lines_of_a_full_month(self):
        # a line is 10 days; a rest of up to 3 days joins the line before it (the +9+3 / -3 rule of SCHEDULE_DAYS)
        self.assertEqual(schedule_days(1, 30), (3, [(1, 10), (11, 20), (21, 30)]))
        self.assertEqual(schedule_days(1, 31), (3, [(1, 10), (11, 20), (21, 31)]))

    def test_lines_short_tail_joins_previous(self):
        self.assertEqual(schedule_days(1, 13), (1, [(1, 13)]))           # 1 + 12 = 13 is not below 13
        self.assertEqual(schedule_days(1, 14), (2, [(1, 10), (11, 14)]))
        self.assertEqual(schedule_days(1, 22), (2, [(1, 10), (11, 22)]))
        self.assertEqual(schedule_days(1, 25), (3, [(1, 10), (11, 20), (21, 25)]))

    def test_lines_start_mid_month(self):
        self.assertEqual(schedule_days(11, 30), (2, [(11, 20), (21, 30)]))

    def test_empty_span(self):
        self.assertFalse(draws_days(1, 0, 0))    # 0 - 0 + 0 = 0
        self.assertTrue(draws_days(1, 3, 30))

    def test_number_field(self):
        self.assertEqual(number_digits(1880, 4), '1880')
        self.assertEqual(number_digits(88, 4), '  88')
        self.assertEqual(number_digits(12, 2), '12')
        self.assertEqual(number_digits(0, 2), ' 0')
        self.assertEqual(number_digits(123, 2), '23')

    def test_icon_records(self):
        self.assertIsNone(icon_record(0))
        self.assertEqual(icon_record(1), 0)
        self.assertEqual(icon_record(87), 86)
        self.assertIsNone(icon_record(88))
        self.assertIsNone(icon_record(97))
        self.assertEqual(icon_record(98), 87)
        self.assertEqual(icon_record(106), 95)   # the last of the 96 records

    def test_icon_span_limits(self):
        self.assertEqual(icon_span(10, 12), [10, 11, 12])
        self.assertEqual(icon_span(12, 10), [])
        self.assertEqual(len(icon_span(1, 32)), 32)
        self.assertEqual(icon_span(1, 33), [])


if __name__ == '__main__':
    unittest.main()
