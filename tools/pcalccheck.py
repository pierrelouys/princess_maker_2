#!/usr/bin/env python3
"""Host-side mirror of src/pcalc.c (KOSO6/PARACALC.ASM), statement by statement.

Used by tests/test_pcalc.py to check the parameter rules without a PSP build. Keep it in step with pcalc.c.
"""
from __future__ import annotations
import random


def s16(v: int) -> int:
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def u16(v: int) -> int:
    return v & 0xFFFF


BASE = ['tairyoku', 'kinryoku', 'chinoh', 'kihin', 'iroke', 'morals', 'shinkoh', 'ingyo', 'kanjusei']
SKILLS = ['sentoh', 'kougeki', 'bougyo', 'mahogijutsu', 'maryoku', 'kohmaryoku',
          'reigi', 'geijyutsu', 'wajyutu', 'ryouri', 'soujisentaku', 'kidate']


class Param:
    def __init__(self, rnd=None):
        self.rnd = rnd or random.Random(1)
        for n in BASE + ['stress']:
            setattr(self, 'b_' + n, 0)
        for n in SKILLS:
            setattr(self, 'v_' + n, 0)
            setattr(self, 't_' + n, 0)
            setattr(self, 'tbk_' + n, 0)
        self.h = dict(senshi=0, maho=0, syakoh=0, kaji=0)
        self.hbk = dict(senshi=0, maho=0, syakoh=0, kaji=0)
        self.v_kogk_kin = 0
        self.nenrei = 10
        self.blood = 0
        self.shincho, self.taijyu, self.bust, self.waist, self.hip = 14800, 3320, 7800, 5130, 7800
        self.flag_kenko = 0
        self.flag_byouki = self.flag_hikouka = self.flag_renai = 0
        self.girl_body, self.girl_face, self.girl_breast, self.girl_dameg = 1, 1, 0, 0
        self.s_byouki = self.s_hikouka = 0
        self.ura_breast_type = self.ura_hip_type = 2
        self.ura_prince = self.ura_father = self.ura_steward = 0
        self.e_etc = [0] * 100
        self.year, self.month_ = 1210, 4

    # RANDAM(n) = 1..n
    def r(self, n):
        return self.rnd.randint(1, n)

    # ---- helpers
    @staticmethod
    def maxstop(v, upper):
        v = s16(v)
        if v > upper:
            return upper
        if v < 0:
            return 0
        return v

    @staticmethod
    def sub_floor0(v, n):
        return 0 if u16(v) < n else s16(u16(v) - n)

    @staticmethod
    def chk0t100(v):
        return 0 if v < 0 else (100 if v > 100 else v)

    @staticmethod
    def months(y1, m1, y2, m2):
        return s16(u16(y2 * 12 + m2 - 1) - u16(y1 * 12 + m1 - 1))

    # ---- evaluation and caps
    def calc_hyoka(self):
        groups = dict(senshi=('sentoh', 'kougeki', 'bougyo'), maho=('mahogijutsu', 'maryoku', 'kohmaryoku'),
                      syakoh=('reigi', 'geijyutsu', 'wajyutu'), kaji=('ryouri', 'soujisentaku', 'kidate'))
        for k, names in groups.items():
            s = s16(sum(getattr(self, 'v_' + n) for n in names))
            self.h[k] = s16(self.h[k] + s16(s - self.hbk[k]))
            self.hbk[k] = s
        for k in self.h:
            self.h[k] = self.maxstop(self.h[k], 999)

    def cutter(self):
        for n in BASE + ['stress']:
            setattr(self, 'b_' + n, self.maxstop(getattr(self, 'b_' + n), 999))

    def days(self):
        self.calc_hyoka()
        self.cutter()

    chkdat = days

    def chk_breast(self):
        self.girl_breast = 1 if self.ura_breast_type > 2 else 0

    def chk_body(self):
        t = (u16(self.shincho) * 95) // 100
        cx = s16(u16(t) - 10500)
        ax = s16(u16(u16(18 - self.nenrei) * 100))
        ax = s16(ax + cx)
        self.girl_body = 1 if self.taijyu < ax else 2

    def srtdat(self):
        self.chk_breast()
        self.chk_body()
        self.calc_hyoka()

    def chk_maxpara(self):
        vals = [getattr(self, 'b_' + n) for n in BASE]
        al, bx = 1, vals[0]
        for i in range(1, 9):
            if bx < vals[i]:
                continue
            al, bx = i + 1, vals[i]
        return al, bx

    def chk_renai(self):
        if self.flag_renai == 0:
            return 0
        m = self.months(self.e_etc[76], self.e_etc[77], self.year, self.month_)
        if u16(m) < 3:
            return 0
        if self.chk_maxpara()[0] != 5:
            return 1
        return 1 if self.ura_father >= 60 else 0

    def chk_iroke(self):
        al, bx = self.chk_maxpara()
        if al != 5 or bx < 100 or self.s_byouki >= 30 or self.s_hikouka >= 30:
            return 0
        return 1

    # ---- monthly growth
    def born_tall(self):
        self.shincho = s16(self.shincho + (self.r(3) + 13 if u16(self.nenrei) < 16 else self.r(5) + 2))

    def born_taiju(self):
        young = u16(self.nenrei) < 16
        k = self.flag_kenko
        if k == 0:
            self.taijyu = s16(self.taijyu + (self.r(4) + 18 if young else self.r(4) + 4))
        elif k == 1:
            self.b_tairyoku = s16(self.b_tairyoku + 10)
            self.taijyu = s16(self.taijyu + (self.r(8) + 27 if young else self.r(6) + 14))
        elif k == 2:
            self.b_tairyoku = self.sub_floor0(self.b_tairyoku, 5)
            self.taijyu = s16(self.taijyu + (self.r(6) + 9 if young else self.r(5)))
        elif k == 3:
            self.b_tairyoku = self.sub_floor0(self.b_tairyoku, 20)
            self.taijyu = s16(self.taijyu - ((self.r(61) - 1) if young else (self.r(51) + 49)))
        self.taijyu = max(2500, min(8000, self.taijyu))

    def born_bust(self):
        t = self.ura_breast_type
        a = self.r(17) + 3 if t == 1 else (self.r(11) + 9 if t == 2 else self.r(29) + 11)
        self.bust = s16(self.bust + a)

    def born_waist(self):
        self.waist = u16((u16(self.shincho) * 3 + 25000 + u16(self.taijyu) * 10) // 20)

    def born_hip(self):
        t = self.ura_hip_type
        a = self.r(7) + 5 if t == 1 else (self.r(9) + 8 if t == 2 else self.r(9) + 19)
        self.hip = s16(self.hip + a)

    def born_blood(self):
        b = self.blood
        if b == 0:
            self.b_morals += 3
            self.b_stress += 2
        elif b == 1:
            self.b_stress = max(0, self.b_stress - 2)
        elif b == 2:
            pass
        else:
            self.b_kanjusei += 2

    def born_shisu(self):
        self.flag_byouki = self.flag_hikouka = 0
        self.girl_dameg = 0
        self.girl_face = 1
        self.s_byouki = self.chk0t100(self.b_stress - self.b_tairyoku)
        self.s_hikouka = self.chk0t100(self.b_stress - max(self.b_morals, self.b_shinkoh))
        if self.s_byouki >= 10:
            self.flag_byouki = 1
        if self.s_byouki >= 90:
            self.girl_dameg = 1
        if self.girl_dameg != 1 and self.s_hikouka >= 10:
            self.flag_hikouka = 1
        sick = self.flag_byouki != 0 and (self.flag_hikouka == 0 or u16(self.s_hikouka) < u16(self.s_byouki))
        if sick:
            self.girl_face = 3
        elif self.flag_hikouka != 0:
            self.girl_face = 2
        elif self.chk_iroke() == 1:
            self.girl_face = 5
        elif self.b_stress == 0:
            self.girl_face = 4
        if self.chk_renai() != 0:
            self.flag_renai = 0
        if self.flag_renai != 0:
            self.ura_prince = self.sub_floor0(self.ura_prince, 2)
            self.ura_father = self.sub_floor0(self.ura_father, 2)
            self.ura_steward = self.sub_floor0(self.ura_steward, 2)
        self.chk_body()
        if self.girl_body == 2:
            self.b_iroke = self.sub_floor0(self.b_iroke, 2)

    def m_born(self):
        bb, bf, bd = self.girl_body, self.girl_face, self.girl_dameg
        self.chk_breast()
        self.born_tall(); self.born_taiju(); self.born_bust(); self.born_waist(); self.born_hip()
        self.born_blood(); self.born_shisu()
        if bd != self.girl_dameg:
            return 3 if self.girl_dameg == 1 else 2
        if self.girl_dameg == 1:
            return 0
        if bb != self.girl_body:
            return 1
        if bf != self.girl_face:
            return 4
        return 0

    # ---- skills
    def v_uper(self):
        for n in SKILLS:
            now = max(0, min(100, getattr(self, 't_' + n)))
            setattr(self, 'v_' + n, s16(getattr(self, 'v_' + n) + s16(now - getattr(self, 'tbk_' + n))))
            setattr(self, 't_' + n, now)
            setattr(self, 'tbk_' + n, now)

    def days10(self):
        self.t_kougeki = s16(self.t_kougeki - self.v_kogk_kin)
        if self.t_kougeki < 0:
            self.t_kougeki = 0
        self.v_kogk_kin = u16(self.b_kinryoku) // 10
        self.t_kougeki = s16(self.t_kougeki + self.v_kogk_kin)
        self.v_uper()
