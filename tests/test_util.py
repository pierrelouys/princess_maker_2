import unittest

from tools.utilcheck import rand999x, irndpar, mod, valstr, borthdaystr


def seq(*xs):
    it = iter(xs)
    return lambda: next(it)


class TestUtil(unittest.TestCase):
    def test_rand999x_small_max_is_returned_as_is(self):
        self.assertEqual(rand999x(0, seq()), 0)
        self.assertEqual(rand999x(1, seq()), 1)

    def test_rand999x_negative_max_is_unsigned_so_999(self):
        self.assertEqual(rand999x(-1, seq(200, 4)), 999 * 100 // (99900 // 999))

    def test_rand999x_range_and_scaling(self):
        for a in range(1, 201):
            for b in (1, 2, 3, 4, 5):
                for m in (2, 10, 100, 500, 999, 5000):
                    r = rand999x(m, seq(a, b))
                    self.assertTrue(0 <= r <= min(m, 999))
        # full width, no scaling loss: 999 -> value stays (ratio 100)
        self.assertEqual(rand999x(999, seq(1, 5)), 0)
        self.assertEqual(rand999x(999, seq(200, 4)), 999)

    def test_irndpar_spread_and_floor(self):
        # value 100, 30%: range 60, centre shift 30 -> 70..130
        vals = {irndpar(100, 30, seq(a, b)) for a in range(1, 201) for b in (1, 2, 3, 4, 5)}
        self.assertTrue(min(vals) >= 70 and max(vals) <= 130)
        self.assertEqual(irndpar(0, 30, seq(1, 1)), 0)
        self.assertEqual(irndpar(10, 500, seq(1, 1)), 0)        # 10 - 50 floored at 0

    def test_mod_signed_and_zero(self):
        self.assertEqual(mod(7, 3), 1)
        self.assertEqual(mod(-7, 3), -1)
        self.assertEqual(mod(7, -3), 1)
        self.assertEqual(mod(7, 0), 0)
        self.assertEqual(mod(-32768, -1), 0)

    def test_valstr_is_unsigned_unpadded(self):
        self.assertEqual(valstr(0), '0')
        self.assertEqual(valstr(123), '123')
        self.assertEqual(valstr(-1), '65535')

    def test_borthdaystr(self):
        self.assertEqual(borthdaystr(1880, 10, 16), '1880/10/16')
        self.assertEqual(borthdaystr(1880, 1, 6), '1880/01/06')
        self.assertEqual(borthdaystr(12, 3, 4), '0012/03/04')


if __name__ == '__main__':
    unittest.main()
