/* calendar.c - game calendar rules, ported routine by routine from KOSO4/WIDCLEND.ASM.
 *
 * Quirks of the original that are kept on purpose:
 *  - the leap-year test always looks at VAL_YEAR, whatever year the caller is asking about, and it
 *    tests (year - 1) against 400 and 100 before testing the year itself against 4 (URUU_CHK);
 *  - the first weekday of the next month is simply "weekday + 1", so CLENDER(4) is meant for the last
 *    day of a month (WIDCLEN_NXT_E);
 *  - arithmetic is 16-bit, like the original registers.
 *
 * Assembly arrays like P_BORTHDAY[2] use byte offsets; here that is word index 1.
 */
#include "calendar.h"
#include "bb.h"
#include "symtab.h"
#include "pcalc.h"

static const u8  MONTH_CNT[12]       = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
static const u16 STEP_SEASON[4]      = { 31 + 28, 31 + 28 + 31 + 30 + 31, 31 + 28 + 31 + 30 + 31 + 30 + 31 + 31,
                                         31 + 28 + 31 + 30 + 31 + 30 + 31 + 31 + 30 + 31 + 30 };
static const u16 STEP_SEASON_URU[4]  = { 31 + 29, 31 + 29 + 31 + 30 + 31, 31 + 29 + 31 + 30 + 31 + 30 + 31 + 31,
                                         31 + 29 + 31 + 30 + 31 + 30 + 31 + 31 + 30 + 31 + 30 };

/* script variables (word cells in g_var) */
static s16  g_dummy[4];
static int  g_ok;
static s16 *V_YEAR, *V_MONTH, *V_WEEK, *V_DAY, *V_A_DAY, *V_M_END, *V_SEASON;
static s16 *F_SHOGATSU, *F_URUBI, *F_CHRISTMAS, *F_G_BORTH, *F_M_BORTH, *F_HOLIDAY, *F_SYUKAKU;
static s16 *P_AGE, *P_BDAY, *P_BMONTH, *P_BYEAR;

/* the module's own cells (BORTH_*, NEXT_M_*) */
static int g_b_year, g_b_month, g_b_day;
static int g_n_year, g_n_month, g_n_endday, g_n_sweek;

static s16 *var(const char *name)
{
    const Sym *s = symtab_find(name);
    if (s && s->is_data) return &g_var[s->addr];
    g_ok = 0;
    return g_dummy;
}

void cal_init(void)
{
    g_ok = 1;
    V_YEAR = var("VAL_YEAR");   V_MONTH = var("VAL_MONTH"); V_WEEK = var("VAL_WEEK");
    V_DAY = var("VAL_DAY");     V_A_DAY = var("VAL_A_DAY"); V_M_END = var("VAL_M_END");
    V_SEASON = var("TM_SEASON");
    F_SHOGATSU = var("FLG_SHOGATSU");   F_URUBI = var("FLG_URUBI");
    F_CHRISTMAS = var("FLG_CHRISTMAS_EVE");
    F_G_BORTH = var("FLG_G_BORTH");     F_M_BORTH = var("FLG_M_BORTH");
    F_HOLIDAY = var("FLG_HOLIDAY");     F_SYUKAKU = var("FLG_SYUKAKU");
    P_AGE = var("P_NENREI");    P_BDAY = var("P_BORTHDAY");
    P_BMONTH = var("P_BORTHMONTH"); P_BYEAR = var("P_BORTHYEAR");
    g_b_year = 0; g_b_month = 8; g_b_day = 15;
    g_n_year = g_n_month = g_n_endday = g_n_sweek = 0;
}

int cal_ready(void) { return g_ok; }

static int month_days(int m)            /* MONTH_CNT[m-1], with the index kept inside the table */
{
    if (m < 1) m = 1;
    if (m > 12) m = 12;
    return MONTH_CNT[m - 1];
}

/* URUU_CHK: 1 = leap year. Uses VAL_YEAR (the original ignores its argument). */
static int uruu(void)
{
    u16 y = (u16)*V_YEAR;
    u16 a = (u16)(y - 1);
    if (a % 400 == 0) return 1;
    if (a % 100 == 0) return 0;
    return (y % 4) == 0;
}

/* MATSUJITSU: last day of a month */
static int matsujitsu(int month)
{
    if (month == 2) return uruu() ? 29 : 28;
    return month_days(month);
}

/* ALL_DAY: day number within the year */
static void all_day(void)
{
    int a = *V_DAY, i, n = *V_MONTH - 1;
    if (n < 0) n = 0;
    if (n > 12) n = 12;
    for (i = 0; i < n; i++) a += (i < 12) ? MONTH_CNT[i] : 0;
    if (uruu() && *V_MONTH > 2) a++;
    *V_A_DAY = (s16)a;
}

void cal_week_check(void)
{
    u16 y, yy, uc, ax;
    all_day();
    y = (u16)*V_YEAR;
    yy = (u16)(y - 1);
    uc = (u16)(yy / 4);
    uc = (u16)(uc - yy / 100);
    uc = (u16)(uc + yy / 400);
    ax = (u16)(uc + y);
    ax = (u16)(ax - 1);
    ax = (u16)(ax + (u16)*V_A_DAY);
    *V_WEEK = (s16)(ax % 7);
}

void cal_season_check(void)
{
    const u16 *step;
    int a;

    *F_SHOGATSU = 0; *F_URUBI = 0; *F_G_BORTH = 0; *F_M_BORTH = 0;
    *F_CHRISTMAS = 0; *F_HOLIDAY = 0; *F_SYUKAKU = 0;

    if (*V_WEEK == 0) *F_HOLIDAY = 1;                 /* Sunday */
    all_day();
    a = *V_A_DAY;
    step = uruu() ? STEP_SEASON_URU : STEP_SEASON;
    if      (a <= (int)step[0]) *V_SEASON = 4;        /* winter 1-2 */
    else if (a <= (int)step[1]) *V_SEASON = 1;        /* spring 3-5 */
    else if (a <= (int)step[2]) *V_SEASON = 2;        /* summer 6-8 */
    else if (a <= (int)step[3]) *V_SEASON = 3;        /* autumn 9-11 */
    else                        *V_SEASON = 4;

    if (*V_MONTH == 2 && *V_DAY == 29) *F_URUBI = 1;
    if (*V_MONTH == 12 && *V_DAY == 24) { *F_CHRISTMAS = 1; *F_HOLIDAY = 1; }
    if (*V_MONTH == 1 && *V_DAY == 1)   { *F_SHOGATSU = 1;  *F_HOLIDAY = 1; }
    if (*V_MONTH == 10 - 1 && *V_DAY >= 21) *F_SYUKAKU = 1;   /* harvest festival preparation */
}

void cal_setup(void)
{
    cal_week_check();
    cal_season_check();
}

/* YOURAGE: age from BORTH_* on the current date */
static int yourage(void)
{
    u16 by = (u16)g_b_year, vy = (u16)*V_YEAR;
    int how;
    u16 vm, bm;
    if (by >= vy) return 0;
    how = (int)(u16)(vy - by - 1);
    vm = (u16)*V_MONTH; bm = (u16)g_b_month;
    if (vm < bm) return how;
    if (vm > bm) return how + 1;
    if ((u16)*V_DAY < (u16)g_b_day) return how;
    return how + 1;
}

int cal_age(int by, int bm, int bd)
{
    g_b_year = by; g_b_month = bm; g_b_day = bd;
    return yourage();
}

/* UPDATE_SET: next day */
static void update_set(void)
{
    if (uruu() && *V_MONTH == 2 && *V_DAY == 28) {
        (*V_DAY)++;                                   /* 29 February */
    } else {
        (*V_DAY)++;
        if (*V_DAY > month_days(*V_MONTH)) {
            *V_DAY = 1;
            (*V_MONTH)++;
            if (*V_MONTH > 12) { *V_MONTH = 1; (*V_YEAR)++; }
        }
    }
    cal_week_check();
    *V_M_END = (s16)matsujitsu(*V_MONTH);
}

/* DAILY_CHECK. The original copies P_BORTHDAY into BORTH_YEAR and P_BORTHYEAR into BORTH_DAY (the
 * names look swapped); CLENDER(3) recomputes both ages right afterwards, so the end result is the same.
 * Kept as in the source; verify against PM2.EXE when PCALC_BORTHDAY is ported. */
static void daily_check(void)
{
    *F_G_BORTH = 0; *F_M_BORTH = 0;

    if (*V_DAY == P_BDAY[0] && *V_MONTH == P_BMONTH[0]) {
        g_b_year = P_BDAY[0]; g_b_month = P_BMONTH[0]; g_b_day = P_BYEAR[0];
        P_AGE[0] = (s16)yourage();
        bb_note_unimplemented("PCALC_BORTHDAY");     /* birthday growth step (KOSO6) */
        *F_G_BORTH = 1;
    }
    if (*V_MONTH == P_BDAY[1] && *V_DAY == P_BMONTH[1]) {
        g_b_year = P_BDAY[1]; g_b_month = P_BMONTH[1]; g_b_day = P_BYEAR[1];
        P_AGE[1] = (s16)yourage();
        *F_M_BORTH = 1;
    }
}

void cal_update(void)
{
    update_set();
    cal_season_check();
    daily_check();

    g_b_year = P_BYEAR[0]; g_b_month = P_BMONTH[0]; g_b_day = P_BDAY[0];
    P_AGE[0] = (s16)yourage();
    g_b_year = P_BYEAR[1]; g_b_month = P_BMONTH[1]; g_b_day = P_BDAY[1];
    P_AGE[1] = (s16)yourage();

    pcalc_days();                                     /* daily parameter step (KOSO6, pcalc.c) */
}

void cal_next_month(int out[4])
{
    int y = *V_YEAR, m = *V_MONTH + 1;
    if (m > 12) { m = 1; y++; }
    g_n_year = y; g_n_month = m;
    g_n_endday = matsujitsu(m);
    g_n_sweek = (*V_WEEK + 1 <= 6) ? *V_WEEK + 1 : 0;
    out[0] = g_n_year; out[1] = g_n_month; out[2] = g_n_endday; out[3] = g_n_sweek;
}

static int back_month(int m) { m--; return m == 0 ? 12 : m; }

/* SPECIAL_DAY_CHK: 0 normal, 1 first day, 2 day of fate, 3 last month, 4..6 one to three months before */
static int special_day(void)
{
    int a;
    if (P_AGE[0] == 10 && *V_MONTH == P_BMONTH[0] && *V_DAY == P_BDAY[0]) return 1;
    if (P_AGE[0] >= 18) return 2;
    if (P_AGE[0] < 17) return 0;
    a = back_month(P_BMONTH[0]);
    if (a == *V_MONTH) return 3;
    a = back_month(a);
    if (a == *V_MONTH) return 4;
    a = back_month(a);
    if (a == *V_MONTH) return 5;
    a = back_month(a);
    if (a == *V_MONTH) return 6;
    return 0;
}

void cal_today(int out[4])
{
    int end = matsujitsu(*V_MONTH);
    int next = (u16)(*V_DAY + 1);
    int week = *V_WEEK + 1;
    if (next > end) next = 1;
    if (week > 6) week = 0;
    out[0] = end; out[1] = next; out[2] = week; out[3] = special_day();
}
