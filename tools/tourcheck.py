#!/usr/bin/env python3
"""Host-side mirror of the logic of src/tour.c (KOSO4/WIDTOUR.ASM, the WWTOUR bracket). Used by tests/test_tour.py.
A Python copy of the rules, not the C code; the drawing is not mirrored (the test reads the segment tables out of src/tour.c
and checks their geometry instead)."""
from __future__ import annotations
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ELE_MAX = (16, 8, 4, 1)
CHAR_MUSUME = 1


def read_tables() -> dict[int, list[list[int]]]:
    """the ELE_n[][7] segment tables as written in src/tour.c"""
    src = (ROOT / 'src' / 'tour.c').read_text(encoding='utf-8')
    out: dict[int, list[list[int]]] = {}
    for lv in (1, 2, 3, 4):
        m = re.search(r'static const u8 ELE_%d\[(\d+)\]\[7\] = \{(.*?)\n\};' % lv, src, re.S)
        assert m, f'ELE_{lv} not found'
        rows = [[int(x) for x in re.findall(r'\d+', r)] for r in re.findall(r'\{([^}]*)\}', m.group(2))]
        assert len(rows) == int(m.group(1))
        out[lv] = rows
    return out


class Tour:
    def __init__(self):
        self.level = self.link = self.cnt = 0
        self.koh = [0] * 9
        self.otsu = [0] * 9
        self.kachi = [0] * 9
        self.team_koh = self.team_otsu = self.char_koh = self.char_otsu = 0
        self.jyoutai = 0
        self.win = [16] + [0] * 16
        self.entry = [0] * 16
        self.attr = [[m] + [0] * m for m in ELE_MAX]
        self.e_level, self.e_number, self.e_attr = 1, 1, 0

    # --- attributes
    def put(self) -> int:
        n = self.e_number & 0xFFFF
        if not 1 <= self.e_level <= 4 or n > ELE_MAX[self.e_level - 1]:
            return 1
        self.attr[self.e_level - 1][n] = self.e_attr
        return 0

    def get(self, lv: int, n: int) -> int:
        return self.attr[lv - 1][n]

    def clr_set(self):
        save = self.e_number
        self.e_attr = 0
        self.e_level = 2
        self.e_number <<= 1; self.put()
        self.e_number -= 1; self.put()
        self.e_level = 1
        self.e_number <<= 1; self.e_number -= 1; self.put()
        for _ in range(3):
            self.e_number += 1; self.put()
        self.e_number = save

    def ele_set(self):
        self.e_level = self.level
        self.e_number = self.link * 2 - 1
        st = self.jyoutai
        if st == 3:
            self.e_attr = 1; self.put()
            self.e_number += 1; self.put()
        elif st == 2:
            self.e_attr = 0; self.put()
            self.e_number += 1
            self.e_attr = 1; self.put()
            if self.e_level == 2:
                self.e_number -= 1
                self.e_level = 1
                self.e_attr = 0
                self.e_number <<= 1; self.put()
                self.e_number -= 1; self.put()
            elif self.e_level == 3:
                self.e_number -= 1
                self.clr_set()
        else:
            self.e_attr = 1; self.put()
            self.e_number += 1
            self.e_attr = 0; self.put()
            if self.e_level == 2:
                self.e_level = 1
                self.e_attr = 0
                self.e_number <<= 1; self.put()
                self.e_number -= 1; self.put()
            elif self.e_level == 3:
                self.clr_set()

    # --- WWTOUR functions
    def start(self):
        for lv in range(4):
            for i in range(1, ELE_MAX[lv] + 1):
                self.attr[lv][i] = 0
        self.win = [16] + [0] * 16

    def show(self, level, link, st):
        self.level, self.link, self.jyoutai = level, link, st
        self.ele_set()

    def char_set(self, n, c):
        if 0 <= n - 1 < 16:
            self.entry[n - 1] = c & 0xFF

    def char_get(self, n):
        return self.entry[n - 1] if 0 <= n - 1 < 16 else 0

    def kickoff(self, level) -> int:
        self.level = level
        k = self.kachi
        if level == 1:
            self.cnt = 8
            self.koh[0] = self.otsu[0] = 8
            for i in range(1, 9):
                self.koh[i], self.otsu[i] = 2 * i - 1, 2 * i
            k[0] = 8
        elif level == 2:
            self.cnt = 4
            self.koh[0] = self.otsu[0] = 4
            for i in range(1, 5):
                self.koh[i], self.otsu[i] = k[2 * i - 1], k[2 * i]
            k[0] = 4
        elif level == 3:
            self.cnt = 2
            self.koh[0] = self.otsu[0] = 2
            self.koh[1], self.otsu[1], self.koh[2], self.otsu[2] = k[1], k[2], k[3], k[4]
            k[0] = 2
        elif level == 4:
            self.cnt = 1
            self.koh[0] = self.otsu[0] = 1
            self.koh[1], self.otsu[1] = k[1], k[2]
            k[0] = 1
        # level out of range: tables untouched, the setup below uses the old count
        self.link = 1
        for _ in range(self.cnt):
            self.jyoutai = 3
            self.ele_set()
            self.link += 1
        return self.cnt

    def get_match(self, link):
        """-> (attr, team koh, team otsu, char koh, char otsu)"""
        self.link = link
        if link <= self.cnt and link <= 8:
            self.team_koh, self.team_otsu = self.koh[link], self.otsu[link]
            self.char_koh = self.char_get(self.team_koh)
            self.char_otsu = self.char_get(self.team_otsu)
        a = 1 if self.char_koh == CHAR_MUSUME else 2 if self.char_otsu == CHAR_MUSUME else 0
        return a, self.team_koh, self.team_otsu, self.char_koh, self.char_otsu

    def end(self, st, level, link):
        self.jyoutai, self.level, self.link = st, level, link
        if link <= 8:
            koh, otsu = self.koh[link], self.otsu[link]
            if st == 2:
                self.kachi[link] = otsu; self.win[koh] = 2; self.win[otsu] = 1
            else:
                self.kachi[link] = koh; self.win[koh] = 1; self.win[otsu] = 2
        self.ele_set()

    def offside(self):
        if self.jyoutai == 2:
            return 1, self.char_otsu, self.char_koh
        return 1, self.char_koh, self.char_otsu

    def sch_fight(self, fighter):
        """-> (found, match number, opponent character)"""
        f = fighter & 0xFF
        for si in range(1, min(self.koh[0], 8) + 1):
            if f == self.char_get(self.koh[si]):
                return 1, si, self.char_get(self.otsu[si])
        for si in range(1, min(self.otsu[0], 8) + 1):
            if f == self.char_get(self.otsu[si]):
                return 1, si, self.char_get(self.koh[si])
        return 0, 0, 0
