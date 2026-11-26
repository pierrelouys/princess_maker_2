import random
import unittest

from tools.tourcheck import Tour, read_tables, ELE_MAX


def fresh(chars=None):
    t = Tour()
    t.start()
    for n in range(1, 17):
        t.char_set(n, (chars or list(range(1, 17)))[n - 1])
    return t


def play(t, rng):
    """play all four rounds with random results; returns the list of (level, link, koh team, otsu team, winner team)"""
    log = []
    for lv in (1, 2, 3, 4):
        n = t.kickoff(lv)
        assert n == {1: 8, 2: 4, 3: 2, 4: 1}[lv]
        for link in range(1, n + 1):
            _, ck, co, _, _ = t.get_match(link)
            st = rng.choice((1, 2))
            t.end(st, lv, link)
            log.append((lv, link, ck, co, ck if st == 1 else co))
    return log


class TestTables(unittest.TestCase):
    def test_every_segment_is_straight_and_chained(self):
        tabs = read_tables()
        for lv, rows in tabs.items():
            self.assertEqual(len(rows), ELE_MAX[lv - 1])
            for r in rows:
                cnt = r[0]
                self.assertIn(cnt, (1, 2))
                pts = [(r[1 + 2 * i], r[2 + 2 * i]) for i in range(cnt + 1)]
                for a, b in zip(pts, pts[1:]):
                    self.assertTrue(a[0] == b[0] or a[1] == b[1], (lv, r))

    def test_pairs_of_elements_meet_at_the_same_point(self):
        """the two elements of a match end on one point, which is where the next round's element starts"""
        tabs = read_tables()
        for lv in (1, 2, 3):
            rows = tabs[lv]
            nxt = tabs[lv + 1]
            for i in range(0, len(rows), 2):
                a, b = rows[i], rows[i + 1]
                ea = (a[1 + 2 * a[0]], a[2 + 2 * a[0]])
                eb = (b[1 + 2 * b[0]], b[2 + 2 * b[0]])
                self.assertEqual(ea, eb, (lv, i))
                pts = [(r[1 + 2 * k], r[2 + 2 * k]) for r in nxt for k in range(r[0] + 1)]
                self.assertTrue(any(p[1] == ea[1] and abs(p[0] - ea[0]) <= 4 for p in pts), (lv, i, ea))

    def test_final_element_joins_the_two_semifinal_ends(self):
        tabs = read_tables()
        r = tabs[4][0]
        self.assertEqual(r[0], 1)
        self.assertEqual((r[1], r[2]), (36, 17))
        self.assertEqual((r[3], r[4]), (44, 17))


class TestBracket(unittest.TestCase):
    def test_round_sizes(self):
        t = fresh()
        self.assertEqual([t.kickoff(1)], [8])
        for link in range(1, 9):
            t.get_match(link); t.end(1, 1, link)
        self.assertEqual(t.kickoff(2), 4)
        for link in range(1, 5):
            t.get_match(link); t.end(1, 2, link)
        self.assertEqual(t.kickoff(3), 2)
        for link in range(1, 3):
            t.get_match(link); t.end(1, 3, link)
        self.assertEqual(t.kickoff(4), 1)

    def test_round_one_pairs_neighbours(self):
        t = fresh()
        t.kickoff(1)
        for link in range(1, 9):
            _, k, o, _, _ = t.get_match(link)
            self.assertEqual((k, o), (2 * link - 1, 2 * link))

    def test_start_of_round_one_switches_every_element_on(self):
        t = fresh()
        t.kickoff(1)
        self.assertEqual(t.attr[0][1:], [1] * 16)

    def test_winners_move_up_and_a_full_tournament_has_one_champion(self):
        for seed in range(30):
            rng = random.Random(seed)
            t = fresh()
            log = play(t, rng)
            self.assertEqual(len(log), 8 + 4 + 2 + 1)
            champ = log[-1][4]
            self.assertEqual(t.win[champ], 1)
            self.assertEqual(sum(1 for x in t.win[1:] if x == 1), 1)
            self.assertEqual(sum(1 for x in t.win[1:] if x == 2), 15)
            # every winner of a round is a team of the next round
            for lv in (1, 2, 3):
                winners = {w for (l, _, _, _, w) in log if l == lv}
                nxt = {x for (l, _, k, o, _) in log if l == lv + 1 for x in (k, o)}
                self.assertEqual(winners, nxt)

    def test_daughter_attribute(self):
        t = fresh()
        t.kickoff(1)
        self.assertEqual(t.get_match(1)[0], 1)     # entry 1 holds character 1 and is koh
        t2 = fresh([2, 1] + list(range(3, 17)))
        t2.kickoff(1)
        self.assertEqual(t2.get_match(1)[0], 2)
        self.assertEqual(t2.get_match(2)[0], 0)

    def test_get_match_out_of_range_keeps_the_last_pairing(self):
        t = fresh()
        t.kickoff(2 - 1)
        t.get_match(3)
        a = t.get_match(9)
        self.assertEqual((a[1], a[2]), (5, 6))

    def test_invalid_round_keeps_the_tables(self):
        t = fresh()
        t.kickoff(1)
        before = (list(t.koh), list(t.otsu), t.cnt)
        t.kickoff(7)
        self.assertEqual((t.koh, t.otsu, t.cnt), before)

    def test_search_fight(self):
        t = fresh()
        t.kickoff(1)
        self.assertEqual(t.sch_fight(1), (1, 1, 2))      # character 1 is koh of match 1, the opponent is character 2
        self.assertEqual(t.sch_fight(4), (1, 2, 3))      # character 4 is otsu of match 2
        self.assertEqual(t.sch_fight(99), (0, 0, 0))

    def test_offside_gives_winner_then_runner_up(self):
        t = fresh()
        t.kickoff(1)
        t.get_match(1)
        t.end(1, 1, 1)
        self.assertEqual(t.offside(), (1, 1, 2))
        t.end(2, 1, 1)
        self.assertEqual(t.offside(), (1, 2, 1))

    def test_char_table_range(self):
        t = fresh()
        t.char_set(0, 9); t.char_set(17, 9)
        self.assertEqual(t.entry, list(range(1, 17)))
        self.assertEqual(t.char_get(0), 0)
        self.assertEqual(t.char_get(16), 16)

    def test_loser_elements_go_dark(self):
        t = fresh()
        t.kickoff(1)
        t.end(1, 1, 1)                       # koh wins match 1
        self.assertEqual((t.attr[0][1], t.attr[0][2]), (1, 0))
        t.end(2, 1, 2)                       # otsu wins match 2
        self.assertEqual((t.attr[0][3], t.attr[0][4]), (0, 1))

    def test_start_clears_everything(self):
        t = fresh()
        t.kickoff(1)
        t.end(1, 1, 1)
        t.start()
        self.assertTrue(all(all(v == 0 for v in a[1:]) for a in t.attr))
        self.assertEqual(t.win[1:], [0] * 16)


if __name__ == "__main__":
    unittest.main()
