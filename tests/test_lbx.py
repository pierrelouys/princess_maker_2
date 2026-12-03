import importlib.util
from pathlib import Path
import struct
import unittest

TOOL = Path(__file__).parents[1] / 'tools' / 'lbx.py'
spec = importlib.util.spec_from_file_location('lbx', TOOL)
mod = importlib.util.module_from_spec(spec)
import sys
sys.modules[spec.name] = mod
spec.loader.exec_module(mod)


def make_archive(entries):
    """Build a test archive from [(name, payload), ...] using the observed layout."""
    payload = b''
    directory = bytearray()
    for name, content in entries:
        n = name.encode('ascii')
        if len(n) > 12:
            raise ValueError('test name too long')
        directory += n.ljust(12, b' ')
        directory += struct.pack('<II', len(payload), len(content))
        payload += content
    footer = struct.pack('<HI', len(entries), len(payload))
    return payload + directory + footer


class LbxReaderTests(unittest.TestCase):
    def test_two_member_archive_round_trip(self):
        b = make_archive([('A.TXT', b'hello'), ('B001A.PT1', b'\x03\x00DATA')])
        archive = mod.parse_lbx(b)
        self.assertEqual(archive.payload_end, 11)
        self.assertEqual([(m.name, m.offset, m.size) for m in archive.members],
                         [('A.TXT', 0, 5), ('B001A.PT1', 5, 6)])
        self.assertEqual(mod.extract_member_bytes(b, archive, 'a.txt'), b'hello')
        self.assertEqual(mod.extract_member_bytes(b, archive, 'B001A.PT1'), b'\x03\x00DATA')

    def test_rejects_footer_mismatch(self):
        b = bytearray(make_archive([('A.TXT', b'hello')]))
        struct.pack_into('<I', b, len(b)-4, 123)
        with self.assertRaises(mod.LbxFormatError): mod.parse_lbx(bytes(b))

    def test_rejects_noncontiguous_member_offsets(self):
        b = bytearray(make_archive([('A.TXT', b'hello'), ('B.TXT', b'world')]))
        directory_start = len(b) - 6 - 2*20
        struct.pack_into('<I', b, directory_start+20+12, 7)
        with self.assertRaises(mod.LbxFormatError): mod.parse_lbx(bytes(b))

    def test_rejects_path_traversal_member_name(self):
        b = make_archive([('../BAD.TXT', b'hello')])
        with self.assertRaises(mod.LbxFormatError): mod.parse_lbx(b)

    def test_duplicate_names_rejected_case_insensitively(self):
        b = make_archive([('A.TXT', b'1'), ('a.txt', b'2')])
        with self.assertRaises(mod.LbxFormatError): mod.parse_lbx(b)

class LbxCheckTests(unittest.TestCase):
    def run_check(self, entries_by_file):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            for name, entries in entries_by_file.items():
                (Path(d) / name).write_bytes(make_archive(entries))
            return mod.check(Path(d))

    def test_good_library_has_no_problems(self):
        libs, members, scripts, problems = self.run_check({'A.LBX': [('X.BIN', b'12'), ('Y.BIN', b'345')]})
        self.assertEqual((libs, members, scripts, problems), (1, 2, 0, []))

    def test_bad_script_and_bad_library_are_reported(self):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            (Path(d) / 'T.LBX').write_bytes(make_archive([('S.TXT', b'not a wrapped script')]))
            (Path(d) / 'B.LBX').write_bytes(b'garbage')
            libs, members, scripts, problems = mod.check(Path(d))
        self.assertEqual((libs, scripts), (2, 0))
        self.assertEqual(len(problems), 2)

    def test_no_libraries_is_a_problem(self):
        self.assertEqual(self.run_check({})[3][0][:7], 'no .LBX')


if __name__ == '__main__': unittest.main()
