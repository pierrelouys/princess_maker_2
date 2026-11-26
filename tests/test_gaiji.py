import os, sys, unittest
HERE = os.path.dirname(__file__)
sys.path.insert(0, os.path.join(HERE, '..', 'tools'))
import gaijicheck as g

DATA = os.path.join(HERE, '..', 'data')
EXE = os.path.join(DATA, 'PM2.EXE')


@unittest.skipUnless(os.path.exists(EXE), 'data/PM2.EXE not present')
class Table(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.exe = open(EXE, 'rb').read()
        cls.tab = g.load_table(cls.exe)

    def test_found_at_known_offset(self):
        self.assertIsNotNone(self.tab)
        self.assertEqual(len(self.tab), 124 * 32)
        self.assertEqual(self.exe[0x1D760:0x1D760 + len(self.tab)], self.tab)

    def test_wrong_build_gives_nothing(self):
        self.assertIsNone(g.load_table(self.exe[:0x1000]))
        broken = bytearray(self.exe); broken[0x1D760 + 5] ^= 1
        self.assertIsNone(g.load_table(bytes(broken)))

    def test_codes(self):
        self.assertIsNotNone(g.glyph(self.tab, 0xF0, 0x40))
        self.assertIsNotNone(g.glyph(self.tab, 0xF0, 0x7F))       # a real slot (indexed directly)
        self.assertIsNotNone(g.glyph(self.tab, 0xF0, 0xBB))
        self.assertIsNone(g.glyph(self.tab, 0xF0, 0xBC))
        self.assertIsNone(g.glyph(self.tab, 0xF0, 0x3F))
        self.assertIsNone(g.glyph(self.tab, 0xF0, 0))              # NUL after a lone 0xF0 at the end of a string
        self.assertIsNone(g.glyph(self.tab, 0x82, 0x40))
        self.assertIsNone(g.glyph(None, 0xF0, 0x40))

    def test_direct_indexing(self):
        self.assertEqual(g.glyph(self.tab, 0xF0, 0x80), self.tab[64 * 32:65 * 32])   # not shifted down past 0x7F

    def test_text_width(self):
        self.assertEqual(g.text_w(self.tab, b'Abc'), 24)
        self.assertEqual(g.text_w(self.tab, bytes([0xF0, 0x40, 0xF0, 0x41, 0xF0, 0x42, 0xF0, 0x43])), 64)
        self.assertEqual(g.text_w(self.tab, bytes([0x41, 0xF0])), 16)    # lone lead byte keeps 8 px per byte
        self.assertEqual(g.text_w(None, bytes([0xF0, 0x40])), 16)        # no table: two plain bytes

    def test_script_codes_all_have_glyphs_and_ink(self):
        runs = g.script_runs(DATA)
        self.assertEqual(len(runs), 31)
        codes = {c for r in runs for c in r}
        self.assertEqual(len(codes), 90)
        for c in codes:
            gl = g.glyph(self.tab, 0xF0, c)
            self.assertIsNotNone(gl, hex(c))
            self.assertTrue(any(gl), hex(c))                      # no used code is an empty glyph

    def test_four_glyph_labels_have_ink_in_every_tile(self):
        for first in (0x40, 0x44, 0x48, 0x4C, 0x50, 0x54, 0xB8):
            for k in range(4):
                self.assertTrue(any(g.glyph(self.tab, 0xF0, first + k)), hex(first + k))


if __name__ == '__main__':
    unittest.main()
