import unittest

from tools import efccheck


class TestEfc(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.d = efccheck.load()

    def test_layout(self):
        d = self.d
        self.assertEqual(len(d), 912)
        self.assertEqual(efccheck.rd16(d, 254), 0x2D0)          # tone area = last table word
        end, tones = efccheck.tones(d)
        self.assertEqual(end, len(d) - 2)                       # the 00 FF marker closes the file
        self.assertEqual(len(tones), 19)

    def test_effect_zero_is_empty(self):
        self.assertEqual(self.d[efccheck.rd16(self.d, 0)], 0x80)

    def test_defined_effects_end_cleanly_and_use_existing_tones(self):
        _, tones = efccheck.tones(self.d)
        ids = {t[0] for t in tones}
        for n in range(1, 17):
            ok, ticks, used = efccheck.walk(self.d, n)
            self.assertTrue(ok, n)
            self.assertGreater(ticks, 0, n)
            self.assertLess(ticks, 600, n)                      # one pass, loops counted once: under about 10 s
            self.assertTrue(set(used) <= ids, (n, used))

    def test_unused_entries_point_to_padding(self):
        for n in range(17, 127):
            self.assertEqual(self.d[efccheck.rd16(self.d, 2 * n)], 0x80, n)


if __name__ == '__main__':
    unittest.main()
