import random
import unittest

from tools.pcalccheck import Param, BASE, SKILLS


def start_girl(seed=1, kenko=0, blood=0):
    p = Param(random.Random(seed))
    p.flag_kenko = kenko
    p.blood = blood
    p.b_tairyoku = 20
    p.b_stress = 0
    return p


class TestPcalc(unittest.TestCase):
    def run_years(self, p, years=8):
        for _ in range(years * 12):
            p.m_born()
            if p.nenrei < 18 and p.rnd.random() < 1 / 12:
                p.nenrei += 1
        return p

    def test_documented_growth(self):
        """Design notes in PARACALC.ASM: 148.00 cm / 33.20 kg grows to about 160 cm / 48.9 kg at the last month."""
        heights, weights = [], []
        for seed in range(40):
            p = Param(random.Random(seed))
            for m in range(96):
                p.nenrei = 10 + m // 12 if m < 72 else 16 + (m - 72) // 12
                p.m_born()
            heights.append(p.shincho)
            weights.append(p.taijyu)
        self.assertAlmostEqual(sum(heights) / len(heights), 16000, delta=100)
        self.assertAlmostEqual(sum(weights) / len(weights), 4892, delta=250)

    def test_weight_limits_all_health_care_choices(self):
        for k in range(5):
            p = start_girl(k, kenko=k)
            for m in range(300):
                p.nenrei = 10 + (m // 12) % 8
                p.m_born()
                self.assertTrue(2500 <= p.taijyu <= 8000, (k, m, p.taijyu))

    def test_diet_loses_weight_ladylike_costs_stamina(self):
        p = start_girl(kenko=3)
        p.taijyu = 5000
        p.b_tairyoku = 30
        p.nenrei = 17
        p.born_taiju()
        self.assertLess(p.taijyu, 5000)
        self.assertEqual(p.b_tairyoku, 10)
        p.b_tairyoku = 15
        p.born_taiju()
        self.assertEqual(p.b_tairyoku, 0)        # unsigned borrow floors at 0

    def test_waist_formula(self):
        p = Param()
        p.shincho, p.taijyu = 14800, 3320
        p.born_waist()
        self.assertEqual(p.waist, 5130)          # source note: starting waist 51.30

    def test_blood_effects(self):
        p = Param(); p.blood = 0
        p.born_blood(); self.assertEqual((p.b_morals, p.b_stress), (3, 2))
        p = Param(); p.blood = 1; p.b_stress = 1
        p.born_blood(); self.assertEqual(p.b_stress, 0)
        p = Param(); p.blood = 3
        p.born_blood(); self.assertEqual(p.b_kanjusei, 2)

    def test_illness_index_and_face(self):
        p = Param()
        p.b_stress, p.b_tairyoku, p.b_morals, p.b_shinkoh = 240, 200, 250, 50
        p.born_shisu()
        self.assertEqual(p.s_byouki, 40)         # source example: stress 240, stamina 200 -> 40 %
        self.assertEqual(p.flag_byouki, 1)
        self.assertEqual(p.girl_face, 3)
        p.b_stress, p.b_tairyoku = 300, 100
        p.born_shisu()
        self.assertEqual(p.s_byouki, 100)
        self.assertEqual(p.girl_dameg, 1)
        self.assertEqual(p.flag_hikouka, 0)      # no delinquency while gravely ill

    def test_illness_beats_smaller_delinquency_and_loses_to_bigger(self):
        p = Param()
        p.b_stress, p.b_tairyoku, p.b_morals, p.b_shinkoh = 240, 200, 100, 50
        p.born_shisu()
        self.assertEqual((p.s_byouki, p.s_hikouka), (40, 100))
        self.assertEqual(p.girl_face, 2)         # the larger index decides the face

    def test_delinquent_face(self):
        p = Param()
        p.b_stress, p.b_tairyoku, p.b_morals, p.b_shinkoh = 100, 100, 50, 80
        p.born_shisu()
        self.assertEqual(p.s_hikouka, 20)        # stress - higher of morals and faith
        self.assertEqual(p.girl_face, 2)

    def test_report_values(self):
        p = Param(random.Random(3))
        seen = set()
        for i in range(400):
            p.b_stress = random.Random(i).choice([0, 50, 400])
            p.b_tairyoku = random.Random(i + 1).choice([0, 100, 300])
            seen.add(p.m_born())
        self.assertTrue(seen <= {0, 1, 2, 3, 4}, seen)

    def test_value_up_follows_target_changes(self):
        p = Param()
        p.t_ryouri = 30
        p.v_uper()
        self.assertEqual(p.v_ryouri, 30)
        p.t_ryouri = 45
        p.v_uper()
        self.assertEqual(p.v_ryouri, 45)
        p.t_ryouri = 250                          # clamped to 100, and the clamp is written back
        p.v_uper()
        self.assertEqual((p.v_ryouri, p.t_ryouri), (100, 100))
        p.v_uper()
        self.assertEqual(p.v_ryouri, 100)         # unchanged target adds nothing

    def test_evaluation_tracks_skill_sums_and_caps(self):
        p = Param()
        p.v_sentoh, p.v_kougeki, p.v_bougyo = 10, 20, 30
        p.calc_hyoka()
        self.assertEqual(p.h['senshi'], 60)
        p.v_sentoh = 15
        p.calc_hyoka()
        self.assertEqual(p.h['senshi'], 65)
        p.v_sentoh = 5000
        p.calc_hyoka()
        self.assertEqual(p.h['senshi'], 999)

    def test_cutter(self):
        p = Param()
        p.b_iroke, p.b_stress, p.b_morals = 1500, -5, 998
        p.cutter()
        self.assertEqual((p.b_iroke, p.b_stress, p.b_morals), (999, 0, 998))

    def test_attack_power(self):
        p = Param()
        p.b_kinryoku = 95
        p.t_kougeki = 10
        p.days10()
        self.assertEqual(p.v_kogk_kin, 9)
        self.assertEqual(p.v_kougeki, 19)         # target 10 + 9 muscle
        p.b_kinryoku = 20
        p.days10()
        self.assertEqual(p.v_kogk_kin, 2)
        self.assertEqual(p.v_kougeki, 12)

    def test_body_shape(self):
        p = Param()
        p.shincho, p.nenrei = 15000, 18
        p.taijyu = 14250 - 10500 - 1
        p.chk_body(); self.assertEqual(p.girl_body, 1)
        p.taijyu += 1
        p.chk_body(); self.assertEqual(p.girl_body, 2)

    def test_month_count(self):
        self.assertEqual(Param.months(1210, 4, 1210, 7), 3)
        self.assertEqual(Param.months(1209, 12, 1210, 1), 1)

    def test_love_lasts_three_months(self):
        p = Param()
        p.flag_renai = 1
        p.e_etc[76], p.e_etc[77] = 1210, 4
        p.year, p.month_ = 1210, 6
        self.assertEqual(p.chk_renai(), 0)
        p.month_ = 7
        p.b_tairyoku = p.b_kinryoku = p.b_chinoh = p.b_kihin = 50
        p.b_iroke = 10                            # lowest -> CHK_MAXPARA = 5 under the source's compare
        p.b_morals = p.b_shinkoh = p.b_ingyo = p.b_kanjusei = 50
        p.ura_father = 10
        self.assertEqual(p.chk_maxpara()[0], 5)
        self.assertEqual(p.chk_renai(), 0)
        p.ura_father = 60
        self.assertEqual(p.chk_renai(), 1)


if __name__ == '__main__':
    unittest.main()
