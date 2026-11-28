#!/usr/bin/env python3
"""Host-side mirror of src/txfeed.c (KOSO4/TALKER.ASM CHARPUT / TKTWAIT / TKTWTIME / TKTCOUNT, KOSO4/WIDTEXT.ASM WID_TEXT_PAC /
WID_TEXT_TIMER, the TXF wrappers of KOSO/BBCTOOL3.ASM). Used by tests/test_txfeed.py. A Python copy of the rules, not the C code.

Ticks are 1/60 s: KOSO2/VPCTIMER.ASM (the DOS/V timer of the English build) programs the PIT with 0x4DAE.
"""
from __future__ import annotations

PIT_HZ = 1193180
DOSV_DIVISOR = 0x4DAE          # VPCTMVSRT: AL=0AEh then AL=04Dh -> 60 ticks per second


def tick_rate() -> float:
    return PIT_HZ / DOSV_DIVISOR


class Feed:
    def __init__(self):
        self.flag = 0           # FLAG_TIMER1
        self.wait = 0           # WAIT_TIMER1
        self.count = 0          # CHR_SHOW_CNT

    def pac(self, timer: int) -> None:                    # WID_TEXT_PAC
        timer &= 0xFFFF
        self.flag = 1 if timer else 0
        self.wait = timer

    def txf(self, fn: int, bx: int = 0) -> None:          # the TXF cases that set the feed
        if fn == 7:
            self.pac(bx)
        elif fn in (10, 11, 12):                              # DOS PM2.EXE 406e / 4075 / 407c: WID_TEXT_PAC(0)
            self.pac(0)

    def char_ticks(self, win_type: int, kutohten: bool = False) -> int:   # CHARPUT
        if not self.flag or win_type == 4:
            return 0
        t = self.wait
        if t and kutohten:
            t = (t << 2) & 0xFFFF
        return t

    def count_reset(self) -> None:                        # TKTSTL / TKTCLR
        self.count = 0

    def count_add(self, n: int) -> None:
        self.count = (self.count + n) & 0xFFFF

    def reading_ticks(self) -> int:                       # WID_TEXT_TIMER
        c = (self.count * 3) & 0xFFFF                         # DOS PM2.EXE 12aea: count * 3, at least 180
        if c < 180:
            c = 180
        return c

    def put_text(self, text: str, win_type: int = 1) -> int:
        """Total ticks to put `text` (every byte is one character, blanks included), counting it for @T."""
        total = 0
        for _ in text:
            total += self.char_ticks(win_type)
            self.count_add(1)
        return total
