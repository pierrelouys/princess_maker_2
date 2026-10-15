from __future__ import annotations
import struct
import unittest

from tools.pt1_to_png import PT1FormatError, images_from_records, parse_pt1, record_to_image, unpack_payload
from tools.inspect_pt1 import is_palette_control


def literal_payload(raw: bytes) -> bytes:
    if len(raw) % 2:
        raise ValueError('PT1 literal commands encode even byte counts')
    return struct.pack('<H', len(raw) // 2) + raw + b'\x00\x00'


def record(kind: int, x: int, y: int, width_bytes: int, height: int, raw: bytes) -> bytes:
    payload = literal_payload(raw)
    return struct.pack('<6H', kind, x, y, width_bytes, height, len(payload)) + payload


class TestUnpackPayload(unittest.TestCase):
    def test_literal_payload(self):
        self.assertEqual(unpack_payload(literal_payload(b'ABCD')), b'ABCD')

    def test_overlapping_backreference(self):
        src = struct.pack('<H', 1) + b'AB' + struct.pack('<HHH', 0x8003, 2, 0)
        self.assertEqual(unpack_payload(src), b'ABABABAB')

    def test_missing_terminator(self):
        with self.assertRaisesRegex(PT1FormatError, 'missing command'):
            unpack_payload(struct.pack('<H', 1) + b'AB')

    def test_invalid_backreference(self):
        with self.assertRaisesRegex(PT1FormatError, 'invalid backreference'):
            unpack_payload(struct.pack('<HHH', 0x8001, 2, 0))

    def test_output_cap(self):
        with self.assertRaisesRegex(PT1FormatError, 'exceeds cap'):
            unpack_payload(literal_payload(b'ABCD'), max_output=2)

    def test_trailing_bytes_after_terminator(self):
        with self.assertRaisesRegex(PT1FormatError, 'trailing bytes'):
            unpack_payload(b'\x00\x00XY')


class TestPT1Records(unittest.TestCase):
    def test_color_record_renders_as_expected(self):
        # Plane zero's MSB is set: the first pixel has palette index 1.
        raw = bytes((0x80, 0x00, 0x00, 0x00))
        records = parse_pt1(record(2, 0, 0, 1, 1, raw))
        image = record_to_image(records[0])
        self.assertEqual(image.size, (8, 1))
        self.assertEqual(image.getpixel((0, 0)), (223, 239, 255, 255))
        self.assertEqual(image.getpixel((1, 0)), (0, 0, 0, 255))

    def test_mask_preceding_color_makes_transparent_pixel(self):
        mask = record(3, 0, 0, 1, 1, bytes((0x80, 0x00)))
        color = record(2, 0, 0, 1, 1, bytes((0, 0, 0, 0)))
        decoded = images_from_records(parse_pt1(mask + color))
        self.assertEqual(len(decoded), 1)
        self.assertEqual(decoded[0][2], 'type-3 mask + type-2 color')
        self.assertEqual(decoded[0][1].getpixel((0, 0))[3], 0)
        self.assertEqual(decoded[0][1].getpixel((1, 0))[3], 255)

    def test_type3_four_plane_fallback(self):
        data = record(3, 0, 0, 1, 1, bytes((0, 0, 0, 0)))
        decoded = images_from_records(parse_pt1(data))
        self.assertIn('compatibility fallback', decoded[0][2])

    def test_truncated_header_rejected(self):
        with self.assertRaisesRegex(PT1FormatError, 'truncated record header'):
            parse_pt1(b'\x02\x00')

    def test_bad_payload_bounds_rejected(self):
        data = struct.pack('<6H', 2, 0, 0, 1, 1, 200) + b'abc'
        with self.assertRaisesRegex(PT1FormatError, 'invalid compressed payload bounds'):
            parse_pt1(data)

    def test_unsupported_control_record_rejected(self):
        with self.assertRaisesRegex(PT1FormatError, 'unsupported record type'):
            parse_pt1(struct.pack('<6H', 4, 0, 0, 1, 1, 4) + b'\x00\x00\x00\x00')

    def test_incomplete_mask_pair_rejected(self):
        with self.assertRaisesRegex(PT1FormatError, 'no following color record'):
            images_from_records(parse_pt1(record(3, 0, 0, 1, 1, bytes((0, 0)))))

    def test_type4_palette_sequence_classified_as_control_only(self):
        first = struct.pack('<6H', 4, 0, 0, 0, 0, 4) + b'ABCD'
        second = struct.pack('<6H', 4, 0, 0, 0, 0, 2) + b'EF'
        self.assertTrue(is_palette_control(first + second))
        self.assertFalse(is_palette_control(first + bytes([2, 0])))


if __name__ == '__main__':
    unittest.main()
