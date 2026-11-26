import unittest

from tools.txfeedcheck import Feed, tick_rate


class TestTxFeed(unittest.TestCase):
    def test_english_build_ticks_at_60_hz(self):
        self.assertAlmostEqual(tick_rate(), 60.0, delta=0.01)

    def test_off_at_start(self):
        f = Feed()
        self.assertEqual(f.char_ticks(1), 0)
        self.assertEqual(f.put_text("Hello world"), 0)

    def test_txf_10_is_two_ticks_per_character(self):
        f = Feed()
        f.txf(10)
        self.assertEqual(f.put_text("Hello world"), 22)        # 11 characters, the blank included

    def test_txf_7_sets_any_timer_and_zero_turns_off(self):
        f = Feed()
        f.txf(7, 5)
        self.assertEqual((f.flag, f.wait), (1, 5))
        self.assertEqual(f.char_ticks(2), 5)
        f.txf(7, 0)
        self.assertEqual((f.flag, f.wait), (0, 0))
        self.assertEqual(f.char_ticks(2), 0)

    def test_txf_11_and_12_turn_the_feed_off(self):
        for fn in (11, 12):
            f = Feed()
            f.txf(10)
            f.txf(fn)
            self.assertEqual(f.char_ticks(1), 0)

    def test_window_type_4_never_waits(self):
        f = Feed()
        f.txf(10)
        self.assertEqual(f.char_ticks(4), 0)
        self.assertEqual(f.char_ticks(3), 2)

    def test_kutohten_waits_four_times_as_long(self):
        f = Feed()
        f.txf(7, 3)
        self.assertEqual(f.char_ticks(1, True), 12)
        f.txf(7, 0x4001)
        self.assertEqual(f.char_ticks(1, True), 4)             # 16 bit wrap of SHL AX,1 twice

    def test_timer_is_a_16_bit_word(self):
        f = Feed()
        f.txf(7, 0x10001)
        self.assertEqual(f.wait, 1)
        f.txf(7, -1)
        self.assertEqual(f.wait, 0xFFFF)

    def test_reading_wait_adds_60_below_60(self):
        f = Feed()
        self.assertEqual(f.reading_ticks(), 60)                # nothing shown
        f.count_add(59)
        self.assertEqual(f.reading_ticks(), 119)
        f.count_add(1)
        self.assertEqual(f.reading_ticks(), 60)                # 60 or more: the count itself
        f.count_add(40)
        self.assertEqual(f.reading_ticks(), 100)

    def test_characters_are_counted_even_with_the_feed_off(self):
        f = Feed()
        f.put_text("abc")
        self.assertEqual(f.count, 3)

    def test_reset_clears_the_count(self):
        f = Feed()
        f.put_text("x" * 80)
        f.count_reset()
        self.assertEqual(f.reading_ticks(), 60)


if __name__ == "__main__":
    unittest.main()
