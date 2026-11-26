"""Python mirror of the layout / paging / selection logic of src/itemwin.c (KOSO4/WIDMULT.ASM). Owner: Mr Brown."""
AREA_MAX = [12, 16, 16, 10, 1]
LOC1_X = [2, 21, 40, 59, 2, 21, 40, 59, 59, 59, 59, 59, 40, 40, 40, 40]
LOC1_Y = [270, 270, 270, 270, 332, 332, 332, 332, 208, 146, 84, 22, 208, 146, 84, 22]
MAX_PAGES = 5


def cell_size(t):
    return (19, 62) if t in (1, 5) else (16, 42)


def type2_start(cnt):
    if cnt <= 6: return 60 + 48 * 3
    if cnt <= 8: return 60 + 48 * 2
    if cnt <= 10: return 60 + 48
    if cnt <= 12: return 60
    return 60 - 48


def loc_xy(t, cnt, n, p5=(54, 120)):
    n = max(0, min(15, n))
    if t == 1: return LOC1_X[n], LOC1_Y[n]
    if t == 5: return p5
    return 46 + 17 * (n & 1), type2_start(cnt) + 48 * (n >> 1)


def pages_of(t, cnt):
    m = AREA_MAX[t - 1]
    return max(1, min(MAX_PAGES, cnt // m + (1 if cnt % m else 0)))


def on_page(t, cnt, page):
    m = AREA_MAX[t - 1]
    return max(0, min(m, cnt - page * m))


def slots(t, cnt, page, cancel=True, func=False):
    """list of (kind, x, y) in the order of the C code"""
    out = []
    n = on_page(t, cnt, page)
    for i in range(n):
        x, y = loc_xy(t, cnt, i)
        out.append(('item', x, y))
    loc = on_page(t, cnt, 0)
    if cancel:
        x, y = loc_xy(t, cnt, loc)
        out.append(('cancel', x + 5, y + 6)); loc += 1
    if pages_of(t, cnt) > 1:
        x, y = loc_xy(t, cnt, loc)
        out.append(('back', x + 5, y - 6)); out.append(('more', x + 5, y - 6 + 34))
    if func:
        out.append(('func0', 2, 160)); out.append(('func1', 2, 194))
    return out


def result(kind, idx, page, t):
    """ISITM for a chosen box"""
    if kind == 'item': return page * AREA_MAX[t - 1] + idx
    if kind == 'cancel': return -1
    return {'func0': -2, 'func1': -3}[kind]
