import unittest

from tools.calcheck import randam_scaled


class TestRandamScaling(unittest.TestCase):
    def test_range_and_coverage(self):
        for m in range(1, 201):
            seen = {randam_scaled(q, m) for q in range(1, 201)}
            self.assertEqual(min(seen), 1, m)
            self.assertEqual(max(seen), m, m)

    def test_even_split_for_divisors_of_200(self):
        for m in (2, 4, 5, 8, 10, 20, 25, 40, 50, 100, 200):
            counts = {}
            for q in range(1, 201):
                r = randam_scaled(q, m)
                counts[r] = counts.get(r, 0) + 1
            self.assertEqual(set(counts.values()), {200 // m}, m)

    def test_over_200_is_capped(self):
        self.assertEqual(max(randam_scaled(q, 500) for q in range(1, 201)), 200)


if __name__ == '__main__':
    unittest.main()
