"""Tests for tools/load_exits.py (pure functions only; no game data needed)."""
import sys, unittest, tempfile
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

    def test_owners(self):
        md = ('## Claims\n\n| Agent | Area | Owns (files) | Touches | Status |\n|---|---|---|---|---|\n'
              '| Mr A | does `FOO` | x | `BAR` glue | on |\n| Mr B (second) | `BAR(1)` | y | z | on |\n'
              '| Mr C | w | v | `BAZ` | on |\n\n## Other\n| Q | `QUX` | | | |\n')
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / 'AGENTS.md'
            f.write_text(md)
            o = le.claim_owners(f, {'FOO', 'BAR', 'BAZ', 'QUX'})
        self.assertEqual(o['FOO'], ['Mr A'])
        self.assertEqual(o['BAR'], ['Mr B (part)'])   # direct owner wins over a touch; args mean a part
        self.assertEqual(o['BAZ'], ['Mr C (touches)'])
        self.assertNotIn('QUX', o)


if __name__ == '__main__':
    unittest.main()
