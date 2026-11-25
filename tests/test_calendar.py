import unittest

from tools.calcheck import Calendar


class TestCalendar(unittest.TestCase):
    def test_week_advances_one_per_day(self):
        c = Calendar()
        c.setup()
        prev = c.week
        for _ in range(365 * 40):
            c.update()
            self.assertEqual(c.week, (prev + 1) % 7, (c.year, c.month, c.day))
            prev = c.week

    def test_year_length(self):
        c = Calendar(year=1210, month=1, day=1)
        c.setup()
        days = 0
        while c.year == 1210:
            c.update()
            days += 1
        self.assertEqual(days, 365)       # 1210 is not a leap year under the original rule
        c = Calendar(year=1212, month=1, day=1)
        c.setup()
        days = 0
        while c.year == 1212:
            c.update()
            days += 1
        self.assertEqual(days, 366)

    def test_leap_day_flag_and_feb_end(self):
        c = Calendar(year=1212, month=2, day=28)
        c.setup()
        c.update()
        self.assertEqual((c.month, c.day, c.flags['urubi']), (2, 29, 1))
        c.update()
        self.assertEqual((c.month, c.day), (3, 1))

    def test_seasons(self):
        for (m, d), s in {(1, 15): 4, (3, 10): 1, (6, 1): 2, (9, 30): 3, (11, 30): 3, (12, 1): 4}.items():
            c = Calendar(year=1210, month=m, day=d)
            c.setup()
            self.assertEqual(c.season, s, (m, d))

    def test_flags(self):
        c = Calendar(year=1210, month=12, day=24)
        c.setup()
        self.assertEqual((c.flags['christmas'], c.flags['holiday']), (1, 1))
        c = Calendar(year=1210, month=9, day=21)
        c.setup()
        self.assertEqual(c.flags['syukaku'], 1)

    def test_age_on_birthday(self):
        c = Calendar(year=1210, month=4, day=1)
        self.assertEqual(c.age(1200, 4, 2), 9)
        c.day = 2
        self.assertEqual(c.age(1200, 4, 2), 10)
        c.year = 1200
        self.assertEqual(c.age(1200, 4, 2), 0)

    def test_start_values_from_parainit(self):
        c = Calendar()       # PARAINIT: 2 April 1210, daughter born 2 April 1200
        c.setup()
        self.assertEqual(c.age(1200, 4, 2), 10)
        self.assertEqual(c.age(1162, 4, 3), 47)

    def test_today_and_next_month(self):
        c = Calendar(year=1210, month=4, day=30)
        c.setup()
        end, nxt, wk, sp = c.today()
        self.assertEqual((end, nxt), (30, 1))
        self.assertEqual(wk, (c.week + 1) % 7)
        y, m, last, sw = c.next_month()
        self.assertEqual((y, m, last), (1210, 5, 31))
        c = Calendar(year=1210, month=12, day=31)
        c.setup()
        self.assertEqual(c.next_month()[:3], (1211, 1, 31))

    def test_special_days(self):
        c = Calendar(year=1210, month=4, day=2)
        c.setup()
        self.assertEqual(c.special_day(), 1)          # tenth birthday
        c.p_age[0] = 17
        c.month = 3
        self.assertEqual(c.special_day(), 3)
        c.month = 2
        self.assertEqual(c.special_day(), 4)
        c.p_age[0] = 18
        self.assertEqual(c.special_day(), 2)


if __name__ == '__main__':
    unittest.main()
