import unittest

from tools.itemscheck import Items, OFF_IN, OFF_IK, OFF_IH, NAME_LEN


def mk():
    it = Items({'V_BOUGYO': 0, 'V_SENTOH': 10, 'B_IROKE': 0, 'B_MORALS': 50, 'E_CAT': 0, 'P_TAIJYU': 5000,
                'V_KOHMARYOKU': 0})
    return it


class TestItems(unittest.TestCase):
    def test_install_and_table_full(self):
        it = mk()
        self.assertEqual(it.inst(43, 10, 3001, 'Plain dress', '', ''), 0)
        self.assertEqual(it.max, 1)
        self.assertEqual(it.text(OFF_IN), 'Plain dress')
        it.dim = 2
        self.assertEqual(it.inst(1, 1, 0, 'a', '', ''), 0)
        self.assertEqual(it.inst(2, 1, 0, 'b', '', ''), 1)      # 1 = table over
        self.assertEqual(it.max, 2)

    def test_up_param_item_applies_on_install_and_reverses_on_kill(self):
        it = mk()
        it.inst(20, 100, 4000, 'charm', 'B_IROKE+10 B_MORALS-20', 'x')
        self.assertEqual(it.vars['B_IROKE'], 10)
        self.assertEqual(it.vars['B_MORALS'], 30)
        it.kill(0)
        self.assertEqual(it.vars['B_IROKE'], 0)
        self.assertEqual(it.vars['B_MORALS'], 50)

    def test_up_once_item_applies_when_killed(self):
        it = mk()
        it.inst(105, 100, 5000, 'pill', 'B_IROKE+45 B_MORALS-100', 'x')
        self.assertEqual(it.vars['B_IROKE'], 0)                 # nothing while carried
        it.kill(0)
        self.assertEqual(it.vars['B_IROKE'], 45)
        self.assertEqual(it.vars['B_MORALS'], 0)                # subtract floors at 0

    def test_subtract_floors_at_zero(self):
        it = mk()
        self.assertEqual(it.prog_check('B_MORALS-100', 0), 0)
        self.assertEqual(it.vars['B_MORALS'], 0)
        self.assertEqual(it.prog_check('B_MORALS+30', 1), 0)    # undo of + is a subtract: still 0
        self.assertEqual(it.vars['B_MORALS'], 0)

    def test_flag_and_set(self):
        it = mk()
        it.prog_check('E_CAT!', 0)
        self.assertEqual(it.vars['E_CAT'], 1)
        it.prog_check('E_CAT!', 1)
        self.assertEqual(it.vars['E_CAT'], 0)
        it.prog_check('V_BOUGYO=7', 0)
        self.assertEqual(it.vars['V_BOUGYO'], 7)

    def test_unknown_symbol_stops_the_program(self):
        it = mk()
        self.assertEqual(it.prog_check('V_BOUGYO+3 NOSUCH+5 V_SENTOH+1', 0), 1)
        self.assertEqual(it.vars['V_BOUGYO'], 3)
        self.assertEqual(it.vars['V_SENTOH'], 10)               # never reached

    def test_icon_search_and_next(self):
        it = mk()
        for ic in (16, 17, 16, 20):
            it.inst(ic, 1, 0, 'n', '', '')
        self.assertEqual(it.srch(1, 16), (1, 0))
        self.assertEqual(it.srch(2, 16), (1, 2))                # BX still 16
        self.assertEqual(it.srch(2, 16), (0, 0))
        self.assertEqual(it.srch(1, 99), (0, 0))

    def test_next_search_uses_bx_of_the_call(self):
        it = mk()
        for ic in (16, 17, 16, 17):
            it.inst(ic, 1, 0, 'n', '', '')
        self.assertEqual(it.srch(1, 16), (1, 0))
        self.assertEqual(it.srch(2, 17), (1, 1))                # not 16: the original takes BX of this call

    def test_failed_search_resets_to_table_start(self):
        it = mk()
        for ic in (16, 17):
            it.inst(ic, 1, 0, 'n', '', '')
        it.srch(1, 17)
        it.srch(1, 99)
        self.assertEqual(it.srch(2, 16), (1, 0))                # F02 rescans from the start

    def test_empty_table_search(self):
        it = mk()
        self.assertEqual(it.srch(1, 5), (0, 0))
        self.assertEqual(it.srch(2, 5), (0, 0))

    def test_get_attr(self):
        it = mk()
        for a in (0, 1000, 1001, 2000, 3001, 4000, 5001, 6001):
            it.inst(1, 1, a, 'n', '', '')
        got = [it.srch(3, r) for r in range(8)]
        self.assertEqual(got, [(0, 0), (1, 0), (1, 1), (2, 0), (3, 1), (4, 0), (5, 1), (0, 1)])
        self.assertEqual(it.srch(3, 20), (0, 20))               # no such record: AX 0, DX = the record asked for

    def test_wear_dress_sets_slot_picture_and_effect(self):
        it = mk()
        it.inst(43, 10, 3001, 'Plain dress', '', '')
        it.inst(46, 500, 3000, 'Cotton dress', 'B_IROKE+10', 'help')
        it.soubi_change(0)
        self.assertEqual(it.dress_num, 1)
        it.soubi_change(1)
        self.assertEqual(it.dress_num, 4)
        self.assertEqual(it.slot[2]['icon'], 46)
        self.assertEqual(it.text(it.slot[2]['on']), 'Cotton dress')
        self.assertEqual(it.vars['B_IROKE'], 10)
        self.assertEqual((it.attr[0], it.attr[1]), (3000, 3001))   # only one dress is worn
        it.soubi_change(0)                                      # back: effect undone
        self.assertEqual(it.vars['B_IROKE'], 0)
        self.assertEqual((it.attr[0], it.attr[1]), (3001, 3000))

    def test_take_off_slot(self):
        it = mk()
        it.inst(11, 50, 2000, 'sword', 'V_KOUGEKI+0', '')
        it.vars['V_KOUGEKI'] = 12
        it.vars['V_KOUGEKI'] = 12
        it.inst(12, 60, 2000, 'axe', 'V_SENTOH+5', '')
        it.soubi_change(1)
        self.assertEqual(it.vars['V_SENTOH'], 15)
        it.srch(5, 2)
        self.assertEqual(it.vars['V_SENTOH'], 10)
        self.assertEqual(it.slot[1]['icon'], 0)
        self.assertEqual(it.text(it.slot[1]['on']), '')
        self.assertEqual(it.attr[1], 2000)

    def test_change_on_missing_record_only_clears_normal_flags(self):
        it = mk()
        it.inst(43, 10, 3001, 'Plain dress', '', '')
        it.soubi_change(7)
        self.assertEqual(it.attr[0], 3001)                      # 3001 is outside 0..999: untouched

    def test_kill_shifts_records_and_cleans_tail(self):
        it = mk()
        for i, n in enumerate(('aa', 'bb', 'cc')):
            it.inst(10 + i, 5 + i, 0, n, '', n + '!')
        it.kill(0)
        self.assertEqual(it.max, 2)
        self.assertEqual([it.icon[i] for i in range(3)], [11, 12, 0])
        self.assertEqual(it.text(OFF_IN), 'bb')
        self.assertEqual(it.text(OFF_IN + NAME_LEN), 'cc')
        self.assertEqual(it.text(OFF_IN + 2 * NAME_LEN), '')
        self.assertEqual(it.text(OFF_IH), 'bb!')

    def test_kill_last_record_leaves_it_behind(self):
        it = mk()
        it.inst(10, 5, 0, 'aa', '', '')
        it.inst(11, 6, 0, 'bb', '', '')
        it.kill(1)
        self.assertEqual(it.max, 1)
        self.assertEqual(it.icon[1], 11)                        # no cleaner for the last record, as in the original
        self.assertEqual(it.text(OFF_IN + NAME_LEN), 'bb')

    def test_kill_missing_record_is_ignored(self):
        it = mk()
        it.inst(10, 5, 0, 'aa', '', '')
        it.kill(5)
        self.assertEqual(it.max, 1)

    def test_full_buffer_has_no_terminator(self):
        it = mk()
        it.inst(1, 1, 0, 'A' * 16, '', '')
        it.inst(2, 1, 0, 'bb', '', '')
        self.assertEqual(it.text(OFF_IN), 'A' * 16 + 'bb')      # STRSETZ leaves a full buffer unterminated

    def test_long_effect_is_cut_at_64(self):
        it = mk()
        it.vars['V_A'] = 0
        long = 'V_A+1 ' * 12                                    # 72 characters
        it.inst(1, 1, 0, 'n', long, '')
        self.assertEqual(len(it.text(OFF_IK)), 64)


if __name__ == '__main__':
    unittest.main()
