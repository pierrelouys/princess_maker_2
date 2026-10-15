import importlib.util
from pathlib import Path
import sys
import unittest

TOOL = Path(__file__).parents[1] / 'tools' / 'unwrap_script.py'
spec = importlib.util.spec_from_file_location('unwrap_script', TOOL)
mod = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = mod
spec.loader.exec_module(mod)


def wrap_transformed_stream(stream: bytes) -> bytes:
    out = bytearray(b'\x01\x04')
    for i, b in enumerate(stream):
        out.append((b + mod.KEY[i % len(mod.KEY)]) & 0xFF)
    return bytes(out)

class ScriptUnwrapTests(unittest.TestCase):
    def test_literal_copy(self):
        # command=2 words, four literal bytes, terminator
        source = wrap_transformed_stream(b'\x02\x00A\x00B\x00\x00\x00')
        self.assertEqual(mod.unwrap_script(source), b'A\x00B\x00')

    def test_overlapping_back_reference(self):
        # literal "AB", then count=1 word copied from 2 bytes back, then terminator
        stream = b'\x01\x00AB\x01\x80\x02\x00\x00\x00'
        source = wrap_transformed_stream(stream)
        self.assertEqual(mod.unwrap_script(source), b'ABAB')

    def test_wrong_signature_rejected(self):
        with self.assertRaises(mod.ScriptFormatError): mod.unwrap_script(b'\x00\x00abcd')

    def test_bad_backreference_rejected(self):
        stream = b'\x01\x80\x04\x00\x00\x00'
        source = wrap_transformed_stream(stream)
        with self.assertRaises(mod.ScriptFormatError): mod.unwrap_script(source)

if __name__ == '__main__': unittest.main()
