import importlib.util
from pathlib import Path
import unittest

TOOL = Path(__file__).parents[1] / 'tools' / 'audit_inputs.py'
spec = importlib.util.spec_from_file_location('audit_inputs', TOOL)
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)

class AuditUtilityTests(unittest.TestCase):
    def test_empty_entropy(self):
        self.assertEqual(mod.byte_entropy(b''), 0.0)

    def test_uniform_entropy(self):
        self.assertAlmostEqual(mod.byte_entropy(bytes(range(256))), 8.0)

    def test_printable_runs(self):
        self.assertEqual(mod.printable_runs(b'\x00Alpha label\x00\x01normal'), ['Alpha label', 'normal'])

    def test_mz_is_detected(self):
        self.assertIn('MZ executable', mod.identify(Path('PM2.EXE'), b'MZ' + b'\0' * 30))

    def test_gnx_signature_is_detected(self):
        self.assertIn('GNX v1.02', mod.identify(Path('F101.GNX'), b'PM2/ver1.02\0' + b'\0' * 16))

    def test_custom_lbx_is_not_mislabeled_simtex(self):
        label = mod.identify(Path('B0.LBX'), b'\x03\x00\x00\x00' + b'\0' * 20)
        self.assertIn('custom LBX-family', label)

if __name__ == '__main__': unittest.main()
