import unittest
from tools.itemwincheck import *


class TestItemwin(unittest.TestCase):
    def test_pages(self):
        self.assertEqual(pages_of(1, 12), 1)
        self.assertEqual(pages_of(1, 13), 2)
        self.assertEqual(pages_of(5, 3), 3)
        self.assertEqual(pages_of(2, 200), 5)
        self.assertEqual(pages_of(1, 0), 1)
        self.assertEqual(on_page(1, 13, 1), 1)
        self.assertEqual(on_page(4, 25, 2), 5)

    def test_type1_locations(self):
        self.assertEqual(loc_xy(1, 5, 0), (2, 270))
        self.assertEqual(loc_xy(1, 5, 8), (59, 208))
        self.assertEqual(loc_xy(1, 5, 12), (40, 208))

    def test_type2_rows(self):
        self.assertEqual(loc_xy(2, 6, 0), (46, 204))
        self.assertEqual(loc_xy(2, 6, 1), (63, 204))
        self.assertEqual(loc_xy(2, 6, 2), (46, 252))
        self.assertEqual(loc_xy(2, 9, 0)[1], 108)
        self.assertEqual(loc_xy(2, 13, 0)[1], 12)

    def test_boxes_follow_page0(self):
        s0 = slots(1, 14, 0)
        s1 = slots(1, 14, 1)
        self.assertEqual([k for k, *_ in s0].count('item'), 12)
        self.assertEqual([k for k, *_ in s1].count('item'), 2)
        self.assertEqual(s0[-3:], s1[-3:])
        self.assertEqual(s0[-3], ('cancel', 45, 214))
        self.assertEqual(s0[-2][1:], (5 + loc_xy(1, 14, 13)[0], loc_xy(1, 14, 13)[1] - 6))
        self.assertEqual(s0[-1][2] - s0[-2][2], 34)

    def test_no_expand_single_page(self):
        self.assertFalse(any(k in ('back', 'more') for k, *_ in slots(2, 5, 0)))

    def test_results(self):
        self.assertEqual(result('item', 3, 1, 1), 15)
        self.assertEqual(result('cancel', 0, 0, 1), -1)
        self.assertEqual(result('func1', 0, 0, 1), -3)


if __name__ == '__main__':
    unittest.main()
