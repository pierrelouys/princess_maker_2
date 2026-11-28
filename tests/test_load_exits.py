"""Tests for tools/load_exits.py (pure functions only; no game data needed)."""
import sys, unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / 'tools'))
import load_exits as le

TEXTS = {
    'A': 'X=1\r\n*FIRST\r\nLOAD("B")\r\n; LOAD("C")\r\n*SECOND\r\n\tLOAD("SSKYUSO,EVNT042")\r\nLOAD("A")\r\n',
}


class T(unittest.TestCase):
    def test_exits(self):
        ex = le.find_exits(TEXTS, ['A'])
        self.assertEqual(ex, [('A', 3, 'FIRST', 'B'), ('A', 6, 'SECOND', 'SSKYUSO'), ('A', 6, 'SECOND', 'EVNT042')])

    def test_wired_target_is_not_an_exit(self):
        self.assertEqual([e[3] for e in le.find_exits(TEXTS, ['A', 'B'])], ['SSKYUSO', 'EVNT042'])


if __name__ == '__main__':
    unittest.main()
