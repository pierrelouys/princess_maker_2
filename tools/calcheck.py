#!/usr/bin/env python3
"""Host-side mirror of psp/src/calendar.c (WIDCLEND.ASM date rules), statement by statement.

Used by tests/test_calendar.py to check the rules without a PSP build. Keep it in step with calendar.c.
"""
from __future__ import annotations

MONTH_CNT = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]


def u16(v: int) -> int:
    return v & 0xFFFF


class Calendar:
    def __init__(self, year=1210, month=4, day=2, p_age=(10, 10), p_bday=(2, 3), p_bmonth=(4, 4), p_byear=(1200, 1162)):
        self.year, self.month, self.day = year, month, day
        self.week = 0
        self.a_day = 0
        self.m_end = 0
        self.season = 0
        self.flags = dict(shogatsu=0, urubi=0, g_borth=0, m_borth=0, christmas=0, holiday=0, syukaku=0)
        self.p_age = list(p_age)
        self.p_bday, self.p_bmonth, self.p_byear = list(p_bday), list(p_bmonth), list(p_byear)
        self.b_year = self.b_month = self.b_day = 0
        self.notes: list[str] = []

    @staticmethod
    def _md(m):
        return MONTH_CNT[min(max(m, 1), 12) - 1]

    def uruu(self):
        y = u16(self.year)
        a = u16(y - 1)
        if a % 400 == 0:
            return 1
        if a % 100 == 0:
            return 0
        return 1 if y % 4 == 0 else 0

    def matsujitsu(self, month):
        if month == 2:
            return 29 if self.uruu() else 28
        return self._md(month)

    def all_day(self):
        a = self.day
        n = min(max(self.month - 1, 0), 12)
        for i in range(n):
            a += MONTH_CNT[i] if i < 12 else 0
        if self.uruu() and self.month > 2:
            a += 1
        self.a_day = a

    def week_check(self):
        self.all_day()
        y = u16(self.year)
        yy = u16(y - 1)
        uc = u16(yy // 4)
        uc = u16(uc - yy // 100)
        uc = u16(uc + yy // 400)
        ax = u16(uc + y)
        ax = u16(ax - 1)
        ax = u16(ax + u16(self.a_day))
        self.week = ax % 7

    def season_check(self):
        f = self.flags
        for k in f:
            f[k] = 0
        if self.week == 0:
            f['holiday'] = 1
        self.all_day()
        a = self.a_day
        if self.uruu():
            step = [31 + 29, 31 + 29 + 31 + 30 + 31, 243 + 1, 334 + 1]
        else:
            step = [31 + 28, 31 + 28 + 31 + 30 + 31, 243, 334]
        if a <= step[0]:
            self.season = 4
        elif a <= step[1]:
            self.season = 1
        elif a <= step[2]:
            self.season = 2
        elif a <= step[3]:
            self.season = 3
        else:
            self.season = 4
        if self.month == 2 and self.day == 29:
            f['urubi'] = 1
        if self.month == 12 and self.day == 24:
            f['christmas'] = f['holiday'] = 1
        if self.month == 1 and self.day == 1:
            f['shogatsu'] = f['holiday'] = 1
        if self.month == 9 and self.day >= 21:
            f['syukaku'] = 1

    def setup(self):
        self.week_check()
        self.season_check()

    def yourage(self):
        by, vy = u16(self.b_year), u16(self.year)
        if by >= vy:
            return 0
        how = u16(vy - by - 1)
        if self.month < self.b_month:
            return how
        if self.month > self.b_month:
            return how + 1
        return how if self.day < self.b_day else how + 1

    def age(self, by, bm, bd):
        self.b_year, self.b_month, self.b_day = by, bm, bd
        return self.yourage()

    def update_set(self):
        if self.uruu() and self.month == 2 and self.day == 28:
            self.day += 1
        else:
            self.day += 1
            if self.day > self._md(self.month):
                self.day = 1
                self.month += 1
                if self.month > 12:
                    self.month = 1
                    self.year += 1
        self.week_check()
        self.m_end = self.matsujitsu(self.month)

    def daily_check(self):
        f = self.flags
        f['g_borth'] = f['m_borth'] = 0
        if self.day == self.p_bday[0] and self.month == self.p_bmonth[0]:
            self.b_year, self.b_month, self.b_day = self.p_bday[0], self.p_bmonth[0], self.p_byear[0]
            self.p_age[0] = self.yourage()
            self.notes.append('PCALC_BORTHDAY')
            f['g_borth'] = 1
        if self.month == self.p_bday[1] and self.day == self.p_bmonth[1]:
            self.b_year, self.b_month, self.b_day = self.p_bday[1], self.p_bmonth[1], self.p_byear[1]
            self.p_age[1] = self.yourage()
            f['m_borth'] = 1

    def update(self):
        self.update_set()
        self.season_check()
        self.daily_check()
        for i in (0, 1):
            self.b_year, self.b_month, self.b_day = self.p_byear[i], self.p_bmonth[i], self.p_bday[i]
            self.p_age[i] = self.yourage()
        self.notes.append('PCALC_DAYS')

    def next_month(self):
        y, m = self.year, self.month + 1
        if m > 12:
            m, y = 1, y + 1
        return (y, m, self.matsujitsu(m), self.week + 1 if self.week + 1 <= 6 else 0)

    @staticmethod
    def _back(m):
        m -= 1
        return 12 if m == 0 else m

    def special_day(self):
        if self.p_age[0] == 10 and self.month == self.p_bmonth[0] and self.day == self.p_bday[0]:
            return 1
        if self.p_age[0] >= 18:
            return 2
        if self.p_age[0] < 17:
            return 0
        a = self.p_bmonth[0]
        for code in (3, 4, 5, 6):
            a = self._back(a)
            if a == self.month:
                return code
        return 0

    def today(self):
        end = self.matsujitsu(self.month)
        nxt = u16(self.day + 1)
        if nxt > end:
            nxt = 1
        wk = self.week + 1
        if wk > 6:
            wk = 0
        return (end, nxt, wk, self.special_day())


def randam_scaled(q: int, max_: int) -> int:
    """RANDAM scaling of one draw q (1..200) for a range of max_; mirrors game.c randam()."""
    if max_ <= 1:
        return 1
    rng = 200 if max_ > 200 else max_
    ratio = 20000 // rng
    r = ((q - 1) * 100) // ratio + 1
    return min(r, rng)
