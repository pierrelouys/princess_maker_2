import os
import struct
import unittest

DATA = os.path.join(os.path.dirname(__file__), "..", "data")
LENS = [10, 45, 2, 19, 5, 22, 161, 7, 147, 14]


def parse(d):
    """independent reader of the PM2/ver1.02 file (PARADISK.ASM PARA_AREA_SAVE); returns the sections"""
    p = 0

    def w():
        nonlocal p
        v = struct.unpack_from("<H", d, p)[0]
        p += 2
        return v

    def s():
        nonlocal p
        n = w()
        b = d[p:p + n]
        p += n
        return b

    out = {"magic": d[:12]}
    p = 12
    out["hdr"] = w()
    out["first"], out["family"] = d[p:p + 18], d[p + 18:p + 36]
    out["date"] = struct.unpack_from("<4H", d, p + 36)
    p += out["hdr"]
    assert w() == 10
    out["tables"] = []
    for _ in range(10):
        n = w()
        out["tables"].append(struct.unpack_from("<%dh" % n, d, p))
        p += 2 * n
    out["names"] = [s() for _ in range(4)]
    out["room"], out["dress_num"] = w(), w()
    out["eq"] = [(w(), w(), s(), s(), s()) for _ in range(3)]
    out["item_max"], out["dim"] = w(), None
    out["dim"] = w()
    out["items"] = [(w(), w(), w(), s(), s(), s()) for _ in range(out["dim"])]
    out["health"] = s()
    out["end"] = p
    return out


class TestSaveData(unittest.TestCase):
    def saves(self):
        names = [n for n in sorted(os.listdir(DATA)) if n.startswith("F1") and n.endswith(".GNX")]
        if not names:
            self.skipTest("no F1xx.GNX in data/")
        return [(n, open(os.path.join(DATA, n), "rb").read()) for n in names]

    def test_every_save_parses_to_the_last_byte(self):
        for n, d in self.saves():
            o = parse(d)
            self.assertEqual(o["magic"], b"PM2/ver1.02\x00", n)
            self.assertEqual(o["hdr"], 44, n)
            self.assertEqual([len(t) for t in o["tables"]], LENS, n)
            self.assertEqual([len(x) for x in o["names"]], [32] * 4, n)
            self.assertEqual(o["dim"], 50, n)
            self.assertEqual([len(x[3]) for x in o["items"]], [16] * 50, n)
            self.assertEqual(len(o["health"]), 16, n)
            self.assertEqual(o["end"], len(d), n)
            self.assertEqual(len(d), 6930, n)

    def test_header_copy_matches_the_body(self):
        """the header repeats the name and the date; the date also sits in the calendar block (VAL_YEAR..VAL_DAY)"""
        for n, d in self.saves():
            o = parse(d)
            self.assertEqual(o["first"].rstrip(b"\0"), o["names"][0].rstrip(b"\0"), n)
            self.assertEqual(o["family"].rstrip(b"\0"), o["names"][2].rstrip(b"\0"), n)
            self.assertEqual(tuple(o["date"]), tuple(o["tables"][9][:4]), n)

    def test_file_names(self):
        # MAKE_FLNAME: "F1xx.GNX" with digits 3 and 4 of the five digit number
        self.assertEqual("F1%02d.GNX" % 1, "F101.GNX")
        self.assertEqual("F1%02d.GNX" % 10, "F110.GNX")


if __name__ == "__main__":
    unittest.main()
