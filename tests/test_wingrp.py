import os, sys, unittest
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'tools'))
import wingrpcheck as w

class Bar(unittest.TestCase):
    def test_tail_length(self):
        self.assertEqual(w.TAIL_LEN, 33)

    def test_every_row_is_eleven_lines(self):
        for rows in (w.R_A, w.R_B, w.R_C, w.R_D, w.R_E, w.R_F, w.R_G, w.R_I, w.R_J, w.R_K, w.R_CAP):
            self.assertEqual(sum(h for h, _, _ in rows), 11)

    def test_track_is_fully_painted_and_stays_inside(self):
        for ln in list(range(0, 89)):
            s = w.Screen(); w.bar_line(s, 100, 50, 88, ln)
            for y in range(50, 61):
                # an empty bar (ln 0) leaves the cap column out, as the original does
                last = 100 + 88 - 1 - (1 if ln == 0 else 0)
                for x in range(100, last + 1):
                    self.assertIsNotNone(s.fb[y][x], (ln, x, y))
            painted = [(x, y) for y in range(w.H) for x in range(w.W) if s.fb[y][x] is not None]
            self.assertTrue(all(100 <= x <= 187 and 50 <= y <= 60 for x, y in painted), ln)

    def test_bar_length_rounds_up_and_clips(self):
        self.assertEqual([w.bar_len(v, 10, 88) for v in (0, 1, 10, 11, 880, 881, 999)], [0, 1, 1, 2, 88, 88, 88])
        self.assertEqual(w.bar_len(400, 400, 64), 1)
        self.assertEqual(w.bar_len(14800, 400, 64), 37)       # 148.00 cm
        self.assertEqual(w.bar_len(-1, 10, 88), 88)           # unsigned divide, as DIV does

class Layout(unittest.TestCase):
    # windows MAINLOOP opens together on the status screen: (x, y, rows)
    SET = [(1, 84, 10), (50, 180, 4), (1, 268, 6), (50, 268, 6)]
    def test_script_windows_fit_and_do_not_overlap(self):
        rs = [w.graph_rect(*t) for t in self.SET]
        for r in rs: self.assertTrue(r[0] >= 0 and r[1] >= 0 and r[2] < w.W and r[3] < w.H, r)
        for i in range(len(rs)):
            for j in range(i + 1, len(rs)):
                a, b = rs[i], rs[j]
                self.assertTrue(a[2] < b[0] or b[2] < a[0] or a[3] < b[1] or b[3] < a[1], (a, b))

    def test_rows_fit_in_their_frame(self):
        x, y, rows = 1, 84, 10
        s = w.Screen(); w.frame(s, x, y, 24, 16*rows+16, (15, 8, 7, 0))
        x1, y1, x2, y2 = w.graph_rect(x, y, rows)
        last_row_bottom = y + 8 + 16*(rows-1) + 15
        self.assertLess(last_row_bottom, y2 - 3)            # inside the bottom border lines (y2-6..y2-3)
        self.assertEqual(s.fb[y1][x1], 0); self.assertEqual(s.fb[y1+1][x1+1], 15)
        self.assertEqual(s.fb[y2][x2], 0)

class Update(unittest.TestCase):
    def test_handle1_ten_rows_alias_handle2(self):
        t = w.Handles()
        t.set(1, 8, 111); t.set(1, 9, 222)
        self.assertEqual((t.get(2, 0), t.get(2, 1)), (111, 222))   # original quirk, kept

    def test_lamp(self):
        self.assertEqual([w.lamp(5, 5), w.lamp(6, 5), w.lamp(4, 5)], ['off', 'up', 'down'])

if __name__ == '__main__':
    unittest.main()
