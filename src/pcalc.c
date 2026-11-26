/* pcalc.c - parameter engine, ported routine by routine from KOSO6/PARACALC.ASM.
 *
 * Original quirks kept on purpose:
 *  - 16-bit arithmetic: every stored value is a word, compares are signed (JL/JGE) or unsigned (JB/JNB) as in the source;
 *  - the weight, height and body measures are in 1/100 units (P_SHINCHO 14800 = 148.00 cm);
 *  - PCALC_BORN_BLOOD, PCALC_BORN_BUST and PCALC_BORN_HIP fall through to the "big" case for an unexpected type;
 *  - PCALC_SA clamps the target value to 0..100 and stores the clamped value back;
 *  - CHK_MAXPARA is documented as "highest ability" but the compare is JL, which keeps the SMALLER value and lets the
 *    later parameter win ties, so it finds the LOWEST ability. Ported as the source reads; check against PM2.EXE.
 * The random numbers come from game.c (RANDAM.ASM port): game_randam(n) = 1..n.
 */
#include "pcalc.h"
#include "bb.h"
#include "game.h"
#include "items.h"
#include "symtab.h"

static s16  g_dummy[4];
static int  g_ok;

/* base abilities */
static s16 *B_TAIRYOKU, *B_KINRYOKU, *B_CHINOH, *B_KIHIN, *B_IROKE, *B_MORALS, *B_SHINKOH, *B_INGYO,
           *B_KANJUSEI, *B_STRESS;
/* evaluations */
static s16 *H_SENSHI, *H_MAHO, *H_SYAKOH, *H_KAJI;
/* skill values (V_*) and training targets (T_*) */
static s16 *V_SENTOH, *V_KOUGEKI, *V_BOUGYO, *V_MAHOGIJUTSU, *V_MARYOKU, *V_KOHMARYOKU,
           *V_REIGI, *V_GEIJYUTSU, *V_WAJYUTU, *V_RYOURI, *V_SOUJISENTAKU, *V_KIDATE;
static s16 *T_SENTOH, *T_KOUGEKI, *T_BOUGYO, *T_MAHOGIJUTSU, *T_MARYOKU, *T_KOHMARYOKU,
           *T_REIGI, *T_GEIJYUTSU, *T_WAJYUTU, *T_RYOURI, *T_SOUJISENTAKU, *T_KIDATE;
/* girl */
static s16 *P_BLOOD, *P_NENREI, *P_SHINCHO, *P_TAIJYU, *P_BUST, *P_WAIST, *P_HIP;
static s16 *GOLD_GIRL;
static s16 *S_BYOUKI, *S_HIKOUKA;
static s16 *FLAG_BYOUKI, *FLAG_HIKOUKA, *FLAG_RENAI, *FLAG_KENKO;
static s16 *GIRL_BODY, *GIRL_FACE, *GIRL_BREAST, *GIRL_DAMEG;
static s16 *URA_BREAST_TYPE, *URA_HIP_TYPE, *URA_PRINCE, *URA_FATHER, *URA_STEWARD;
static s16 *E_ETC;
static int  g_e_etc_words;
static s16 *VAL_YEAR, *VAL_MONTH;

/* cells of the original DATA segment that no script can name (PARAMETR.ASM) */
static s16 V_KOGK_KIN;
static s16 T_BK[12];
static s16 H_BK_SENSHI, H_BK_MAHO, H_BK_SYAKOH, H_BK_KAJI;
#define GOLD_UPPER_VALUE 100000000L

static s16 *var(const char *name)
{
    const Sym *s = symtab_find(name);
    if (s && s->is_data) return &g_var[s->addr];
    g_ok = 0;
    return g_dummy;
}

void pcalc_init(void)
{
    const Sym *e;
    g_ok = 1;
    B_TAIRYOKU = var("B_TAIRYOKU"); B_KINRYOKU = var("B_KINRYOKU"); B_CHINOH = var("B_CHINOH");
    B_KIHIN = var("B_KIHIN");       B_IROKE = var("B_IROKE");       B_MORALS = var("B_MORALS");
    B_SHINKOH = var("B_SHINKOH");   B_INGYO = var("B_INGYO");       B_KANJUSEI = var("B_KANJUSEI");
    B_STRESS = var("B_STRESS");

    H_SENSHI = var("H_SENSHI"); H_MAHO = var("H_MAHO"); H_SYAKOH = var("H_SYAKOH"); H_KAJI = var("H_KAJI");

    V_SENTOH = var("V_SENTOH");   V_KOUGEKI = var("V_KOUGEKI");   V_BOUGYO = var("V_BOUGYO");
    V_MAHOGIJUTSU = var("V_MAHOGIJUTSU"); V_MARYOKU = var("V_MARYOKU"); V_KOHMARYOKU = var("V_KOHMARYOKU");
    V_REIGI = var("V_REIGI");     V_GEIJYUTSU = var("V_GEIJYUTSU"); V_WAJYUTU = var("V_WAJYUTU");
    V_RYOURI = var("V_RYOURI");   V_SOUJISENTAKU = var("V_SOUJISENTAKU"); V_KIDATE = var("V_KIDATE");

    T_SENTOH = var("T_SENTOH");   T_KOUGEKI = var("T_KOUGEKI");   T_BOUGYO = var("T_BOUGYO");
    T_MAHOGIJUTSU = var("T_MAHOGIJUTSU"); T_MARYOKU = var("T_MARYOKU"); T_KOHMARYOKU = var("T_KOHMARYOKU");
    T_REIGI = var("T_REIGI");     T_GEIJYUTSU = var("T_GEIJYUTSU"); T_WAJYUTU = var("T_WAJYUTU");
    T_RYOURI = var("T_RYOURI");   T_SOUJISENTAKU = var("T_SOUJISENTAKU"); T_KIDATE = var("T_KIDATE");

    P_BLOOD = var("P_BLOOD");     P_NENREI = var("P_NENREI");
    P_SHINCHO = var("P_SHINCHO"); P_TAIJYU = var("P_TAIJYU"); P_BUST = var("P_BUST");
    P_WAIST = var("P_WAIST");     P_HIP = var("P_HIP");
    GOLD_GIRL = var("GOLD_GIRL");
    S_BYOUKI = var("S_BYOUKI");   S_HIKOUKA = var("S_HIKOUKA");
    FLAG_BYOUKI = var("FLAG_BYOUKI"); FLAG_HIKOUKA = var("FLAG_HIKOUKA");
    FLAG_RENAI = var("FLAG_RENAI");   FLAG_KENKO = var("FLAG_KENKO");
    GIRL_BODY = var("GIRL_BODY"); GIRL_FACE = var("GIRL_FACE");
    GIRL_BREAST = var("GIRL_BREAST"); GIRL_DAMEG = var("GIRL_DAMEG");
    URA_BREAST_TYPE = var("URA_BREAST_TYPE"); URA_HIP_TYPE = var("URA_HIP_TYPE");
    URA_PRINCE = var("URA_PRINCE"); URA_FATHER = var("URA_FATHER"); URA_STEWARD = var("URA_STEWARD");
    VAL_YEAR = var("VAL_YEAR");   VAL_MONTH = var("VAL_MONTH");

    e = symtab_find("E_ETC");
    if (e && e->is_data) { E_ETC = &g_var[e->addr]; g_e_etc_words = e->size; }
    else { E_ETC = g_dummy; g_e_etc_words = 0; g_ok = 0; }

    V_KOGK_KIN = 0;
    memset(T_BK, 0, sizeof(T_BK));
    H_BK_SENSHI = H_BK_MAHO = H_BK_SYAKOH = H_BK_KAJI = 0;
}

int pcalc_ready(void) { return g_ok; }

/* E_ETC[n*2] in the assembly is word n; out of range reads give 0 so a wrong table size cannot crash */
static s16 e_etc(int n) { return (n >= 0 && n < g_e_etc_words) ? E_ETC[n] : 0; }

/* ------------------------------------------------------------------ small helpers */

static int rnd(int max) { return game_randam(max); }

/* MAXCUT: above upper -> upper, else below 0 -> 0 (signed) */
static void maxstop(s16 *v, int upper)
{
    if (*v > upper) *v = (s16)upper;
    else if (*v < 0) *v = 0;
}

/* SUB v,n then "JNB": an unsigned borrow sets the value to 0 */
static void sub_floor0(s16 *v, int n)
{
    if ((u16)*v < (u16)n) *v = 0;
    else *v = (s16)((u16)*v - (u16)n);
}

static int chk0t100(int v) { return v < 0 ? 0 : (v > 100 ? 100 : v); }

/* PCALC_MONTH: months from (y1,m1) to (y2,m2); 16-bit like the original */
int pcalc_month(int y1, int m1, int y2, int m2)
{
    u16 a = (u16)((u16)y1 * 12u + (u16)m1 - 1u);
    u16 b = (u16)((u16)y2 * 12u + (u16)m2 - 1u);
    return (s16)(u16)(b - a);
}

/* ------------------------------------------------------------------ evaluation and caps */

/* CALC_HYOKA: each evaluation follows the change of the sum of its three skills since the last call */
static void hyoka_one(s16 *h, s16 *bk, int sum)
{
    s16 s = (s16)sum;
    *h = (s16)(*h + (s16)(s - *bk));
    *bk = s;
}

static void calc_hyoka(void)
{
    hyoka_one(H_SENSHI, &H_BK_SENSHI, *V_SENTOH + *V_KOUGEKI + *V_BOUGYO);
    hyoka_one(H_MAHO,   &H_BK_MAHO,   *V_MAHOGIJUTSU + *V_MARYOKU + *V_KOHMARYOKU);
    hyoka_one(H_SYAKOH, &H_BK_SYAKOH, *V_REIGI + *V_GEIJYUTSU + *V_WAJYUTU);
    hyoka_one(H_KAJI,   &H_BK_KAJI,   *V_RYOURI + *V_SOUJISENTAKU + *V_KIDATE);
    maxstop(H_SENSHI, 999); maxstop(H_MAHO, 999); maxstop(H_SYAKOH, 999); maxstop(H_KAJI, 999);
}

/* PCALC_CUTTER */
static void cutter(void)
{
    maxstop(B_TAIRYOKU, 999); maxstop(B_KINRYOKU, 999); maxstop(B_CHINOH, 999); maxstop(B_KIHIN, 999);
    maxstop(B_IROKE, 999);    maxstop(B_MORALS, 999);   maxstop(B_SHINKOH, 999); maxstop(B_INGYO, 999);
    maxstop(B_KANJUSEI, 999); maxstop(B_STRESS, 999);
}

/* ------------------------------------------------------------------ body checks */

static void chk_breast(void)
{
    *GIRL_BREAST = 0;
    if (*URA_BREAST_TYPE > 2) *GIRL_BREAST = 1;
}

/* CHK_BODY: standard weight = height * 0.95 - 105 + (18 - age); at or above it the girl is drawn heavy */
static void chk_body(void)
{
    u32 t = ((u32)(u16)*P_SHINCHO * 95u) / 100u;
    s16 cx = (s16)(u16)((u16)t - 10500u);
    s16 ax = (s16)(u16)(((u16)(18 - *P_NENREI) * 100u) & 0xFFFFu);
    ax = (s16)(u16)((u16)ax + (u16)cx);
    *GIRL_BODY = 1;
    if (!(*P_TAIJYU < ax)) *GIRL_BODY = 2;
}

/* CHK_MAXPARA: number of a base ability (1 stamina, 2 strength, 3 intelligence, 4 grace, 5 sex appeal, 6 morals,
 * 7 faith, 8 sin, 9 sensitivity). The comment in the source says "highest", the code (CMP, JL skips the update)
 * ends on the lowest, the later one winning a tie. Kept as written. *best gets the value. */
static int chk_maxpara(int *best)
{
    const s16 *p[9];
    int al = 1, bx, i;
    p[0] = B_TAIRYOKU; p[1] = B_KINRYOKU; p[2] = B_CHINOH; p[3] = B_KIHIN; p[4] = B_IROKE;
    p[5] = B_MORALS;   p[6] = B_SHINKOH;  p[7] = B_INGYO; p[8] = B_KANJUSEI;
    bx = *p[0];
    for (i = 1; i < 9; i++) {
        if (bx < *p[i]) continue;          /* JL: strictly smaller keeps the old maximum */
        al = i + 1;
        bx = *p[i];
    }
    if (best) *best = bx;
    return al;
}

/* CHK_RENAI: 1 = leaves the love state, 0 = stays (or was never in it). Love lasts three months at least. */
static int chk_renai(void)
{
    int m;
    if (*FLAG_RENAI == 0) return 0;
    m = pcalc_month(e_etc(76), e_etc(77), *VAL_YEAR, *VAL_MONTH);
    if ((u16)m < 3) return 0;
    if (chk_maxpara(NULL) != 5) return 1;
    if (*URA_FATHER >= 60) return 1;
    return 0;
}

/* CHK_IROKE: 1 = the sexy face: sex appeal is the "max" ability per CHK_MAXPARA (see there), at least 100, and neither illness nor delinquency index reach 30 */
static int chk_iroke(void)
{
    int best = 0;
    if (chk_maxpara(&best) != 5) return 0;
    if (best < 100) return 0;
    if (*S_BYOUKI >= 30) return 0;
    if (*S_HIKOUKA >= 30) return 0;
    return 1;
}

/* ------------------------------------------------------------------ monthly growth */

static void born_tall(void)
{
    if ((u16)*P_NENREI < 16) *P_SHINCHO = (s16)(*P_SHINCHO + rnd(3) + 13);   /* 0.14 .. 0.16 */
    else                     *P_SHINCHO = (s16)(*P_SHINCHO + rnd(5) + 2);    /* 0.03 .. 0.07 */
}

static void born_taiju(void)
{
    int young = (u16)*P_NENREI < 16;
    switch (*FLAG_KENKO) {
    case 0:                                         /* "do not push her": ordinary change */
        *P_TAIJYU = (s16)(*P_TAIJYU + (young ? rnd(4) + 18 : rnd(4) + 4));
        break;
    case 1:                                         /* "make her sturdy" */
        *B_TAIRYOKU = (s16)(*B_TAIRYOKU + 10);
        *P_TAIJYU = (s16)(*P_TAIJYU + (young ? rnd(8) + 27 : rnd(6) + 14));
        break;
    case 2:                                         /* "make her ladylike" */
        sub_floor0(B_TAIRYOKU, 5);
        *P_TAIJYU = (s16)(*P_TAIJYU + (young ? rnd(6) + 9 : rnd(5)));
        break;
    case 3:                                         /* diet */
        sub_floor0(B_TAIRYOKU, 20);
        if (young) *P_TAIJYU = (s16)(*P_TAIJYU - (rnd(61) - 1));
        else       *P_TAIJYU = (s16)(*P_TAIJYU - (rnd(51) + 49));
        break;
    default: break;                                 /* any other value: no weight change */
    }
    if (*P_TAIJYU < 2500) *P_TAIJYU = 2500;         /* weight stays within 25.00 .. 80.00 */
    if (*P_TAIJYU > 8000) *P_TAIJYU = 8000;
}

static void born_bust(void)
{
    int a;
    switch (*URA_BREAST_TYPE) {
    case 1:  a = rnd(17) + 3;  break;
    case 2:  a = rnd(11) + 9;  break;
    default: a = rnd(29) + 11; break;               /* 3 and anything else */
    }
    *P_BUST = (s16)(*P_BUST + a);
}

/* waist = ((height * 0.3) + 25 + weight) / 2, kept in 1/100 units: (H*3 + 25000 + W*10) / 20 */
static void born_waist(void)
{
    u32 v = (u32)(u16)*P_SHINCHO * 3u + 25000u + (u32)(u16)*P_TAIJYU * 10u;
    *P_WAIST = (s16)(u16)(v / 20u);
}

static void born_hip(void)
{
    int a;
    switch (*URA_HIP_TYPE) {
    case 1:  a = rnd(7) + 5;  break;
    case 2:  a = rnd(9) + 8;  break;
    default: a = rnd(9) + 19; break;                /* 3 and anything else */
    }
    *P_HIP = (s16)(*P_HIP + a);
}

static void born_blood(void)
{
    switch (*P_BLOOD) {
    case 0:  *B_MORALS = (s16)(*B_MORALS + 3); *B_STRESS = (s16)(*B_STRESS + 2); break;   /* A */
    case 1:  *B_STRESS = (s16)(*B_STRESS - 2); if (*B_STRESS < 0) *B_STRESS = 0; break;   /* B */
    case 2:  break;                                                                         /* O */
    default: *B_KANJUSEI = (s16)(*B_KANJUSEI + 2); break;                                   /* AB */
    }
}

/* illness and delinquency indexes, the face to draw, love state, body shape */
static void born_shisu(void)
{
    int a, b;
    *FLAG_BYOUKI = 0;
    *FLAG_HIKOUKA = 0;
    *GIRL_DAMEG = 0;
    *GIRL_FACE = 1;

    *S_BYOUKI = (s16)chk0t100(*B_STRESS - *B_TAIRYOKU);          /* illness index: stress - stamina */
    a = *B_MORALS; b = *B_SHINKOH;
    if (a < b) a = b;                                            /* the higher of morals and faith */
    *S_HIKOUKA = (s16)chk0t100(*B_STRESS - a);                   /* delinquency index */

    if (*S_BYOUKI >= 10) *FLAG_BYOUKI = 1;
    if (*S_BYOUKI >= 90) *GIRL_DAMEG = 1;
    if (*GIRL_DAMEG != 1 && *S_HIKOUKA >= 10) *FLAG_HIKOUKA = 1; /* no delinquency while gravely ill */

    {
        int sick_face = 0;                                       /* 1 = expression 3 */
        if (*FLAG_BYOUKI != 0) {
            if (*FLAG_HIKOUKA == 0) sick_face = 1;
            else if ((u16)*S_HIKOUKA < (u16)*S_BYOUKI) sick_face = 1;
        }
        if (sick_face) *GIRL_FACE = 3;
        else if (*FLAG_HIKOUKA != 0) *GIRL_FACE = 2;
        else if (chk_iroke() == 1) *GIRL_FACE = 5;
        else if (*B_STRESS == 0) *GIRL_FACE = 4;
    }

    if (chk_renai() != 0) *FLAG_RENAI = 0;

    if (*FLAG_RENAI != 0) {                                      /* in love: relations fall by 2 each month */
        sub_floor0(URA_PRINCE, 2);
        sub_floor0(URA_FATHER, 2);
        sub_floor0(URA_STEWARD, 2);
    }

    chk_body();
    if (*GIRL_BODY == 2) sub_floor0(B_IROKE, 2);                 /* a heavy girl loses sex appeal */
}

/* ------------------------------------------------------------------ training skill values */

/* VALUEUP: target t is clamped to 0..100, the skill v moves by the change since last time */
static void valueup(s16 *v, s16 *t, s16 *bk)
{
    int now = *t;
    if (now > 100) now = 100;
    if (now < 0) now = 0;
    *v = (s16)(*v + (s16)(now - *bk));
    *t = (s16)now;
    *bk = (s16)now;
}

void pcalc_v_uper(void)
{
    valueup(V_SENTOH, T_SENTOH, &T_BK[0]);
    valueup(V_KOUGEKI, T_KOUGEKI, &T_BK[1]);
    valueup(V_BOUGYO, T_BOUGYO, &T_BK[2]);
    valueup(V_MAHOGIJUTSU, T_MAHOGIJUTSU, &T_BK[3]);
    valueup(V_MARYOKU, T_MARYOKU, &T_BK[4]);
    valueup(V_KOHMARYOKU, T_KOHMARYOKU, &T_BK[5]);
    valueup(V_REIGI, T_REIGI, &T_BK[6]);
    valueup(V_GEIJYUTSU, T_GEIJYUTSU, &T_BK[7]);
    valueup(V_WAJYUTU, T_WAJYUTU, &T_BK[8]);
    valueup(V_RYOURI, T_RYOURI, &T_BK[9]);
    valueup(V_SOUJISENTAKU, T_SOUJISENTAKU, &T_BK[10]);
    valueup(V_KIDATE, T_KIDATE, &T_BK[11]);
}

/* ------------------------------------------------------------------ entry points */

void pcalc_days(void)
{
    calc_hyoka();
    cutter();
}

void pcalc_chkdat(void)
{
    calc_hyoka();
    cutter();
}

void pcalc_srtdat(void)
{
    chk_breast();
    chk_body();
    calc_hyoka();
}

void pcalc_chk_body(void)
{
    chk_breast();
    chk_body();
}

/* PCALC_KOUGEKI: attack power follows strength / 10 */
void pcalc_10days(void)
{
    *T_KOUGEKI = (s16)(*T_KOUGEKI - V_KOGK_KIN);
    if (*T_KOUGEKI < 0) *T_KOUGEKI = 0;
    V_KOGK_KIN = (s16)((u16)*B_KINRYOKU / 10u);
    *T_KOUGEKI = (s16)(*T_KOUGEKI + V_KOGK_KIN);
    pcalc_v_uper();
}

/* PCALC_M_BORN, plus the change report CLENDER(7) gives in BX (BBCTOOL3.ASM CLENDER_07FSUB):
 * 0 nothing, 1 body shape changed, 2 grave illness -> normal, 3 normal -> grave illness, 4 face only */
int pcalc_m_born(void)
{
    s16 bak_body = *GIRL_BODY, bak_face = *GIRL_FACE, bak_dameg = *GIRL_DAMEG;

    chk_breast();
    born_tall();
    born_taiju();
    born_bust();
    born_waist();
    born_hip();
    born_blood();
    born_shisu();

    if (bak_dameg != *GIRL_DAMEG) return *GIRL_DAMEG == 1 ? 3 : 2;
    if (*GIRL_DAMEG == 1) return 0;
    if (bak_body != *GIRL_BODY) return 1;
    if (bak_face != *GIRL_FACE) return 4;
    return 0;
}

void pcalc_borthday(void)
{
    *B_IROKE = (s16)(*B_IROKE + e_etc(40));        /* sex appeal grows once a year by its starting value */
}

/* ------------------------------------------------------------------ money (GOLD_GIRL is a 32 bit value in two words) */

static s32 gold_get(void) { return (s32)((u32)(u16)GOLD_GIRL[0] | ((u32)(u16)GOLD_GIRL[1] << 16)); }

static void gold_set(s32 v)
{
    GOLD_GIRL[0] = (s16)(u16)((u32)v & 0xFFFFu);
    GOLD_GIRL[1] = (s16)(u16)(((u32)v >> 16) & 0xFFFFu);
}

void pcalc_gold_add(int v)
{
    s32 g = gold_get() + (s32)(u16)v;
    if (g > GOLD_UPPER_VALUE) g = GOLD_UPPER_VALUE;
    gold_set(g);
}

void pcalc_gold_sub(int v)
{
    s32 g = gold_get() - (s32)(u16)v;
    if (g < 0) g = 0;
    gold_set(g);
}

void pcalc_gold_sub2(int v) { gold_set(gold_get() - (s32)(u16)v); }

int pcalc_gold_cmp(int v)
{
    s32 g = gold_get(), x = (s32)(u16)v;
    if (g < 0) return 2;
    if (g > 0xFFFF) return 3;
    if (x < g) return 3;
    if (x > g) return 2;
    return 1;
}

/* ------------------------------------------------------------------ PARA_CLEAR (KOSO6/PARAMETR.ASM) */

/* The original clears byte ranges between assembler labels (PARA_*_TOP .. PARA_*_END). The labels are not in the symbol
 * table, so each block starts at its first named variable and runs for the length the source gives (checked against the
 * symbol addresses of the English PM2.EXE: base, technical, money, profile, counter, ura and event blocks match exactly).
 * Words are counted in g_var, which keeps the EXE spacing of the variables. Not cleared: the name strings STR_NM,
 * STR_FM, STR_NM_01, STR_FM_01, the item name / effect / help strings and the health-care string (DNSTR ... HLSTR);
 * none of them is a script symbol and this port keeps names elsewhere. */
static void clear_block(const char *first, int words)
{
    const Sym *s = symtab_find(first);
    if (!s || !s->is_data || s->addr + words > VAR_WORDS) return;
    memset(&g_var[s->addr], 0, (size_t)words * sizeof(s16));
}

static void set_cell(const char *name, int value)
{
    const Sym *s = symtab_find(name);
    if (s && s->is_data) g_var[s->addr] = (s16)value;
}

void pcalc_para_clear(void)
{
    static const struct { const char *first; int words; } BLOCK[] = {
        { "B_TAIRYOKU", 10 },       /* PARA_BASEVALUE: the nine base abilities and stress */
        { "H_SENSHI", 45 },         /* PARA_TECHVALUE: evaluations, skills, targets, backups */
        { "GOLD_GIRL", 2 },         /* PARA_MONEY */
        { "P_BLOOD", 19 },          /* PARA_PROFILE */
        { "W_HP_MAX", 5 },          /* PARA_BATLE_STATUS */
        { "S_BYOUKI", 22 },         /* PARA_STATUS */
        { "RUN_OSHIRO", 161 },      /* PARA_COUNTER */
        { "URA_BREAST_TYPE", 7 },   /* PARA_URA_VALUE */
        { "E_RIVAL", 147 },         /* PARA_EVENT */
        { "VAL_YEAR", 14 },         /* PARA_CALENDAR */
        { "ITEM_ICON", 50 }, { "ITEM_GOLD", 50 }, { "ITEM_ATTR", 50 },
        { NULL, 0 }
    };
    static const char *ZERO[] = { "DRESS_NUM", "DRESS_ICON", "DRESS_GOLD", "EQUIP_ICON", "EQUIP_GOLD",
                                  "ARMS_ICON", "ARMS_GOLD", "ITEM_MAX", NULL };
    int i;
    for (i = 0; BLOCK[i].first; i++) clear_block(BLOCK[i].first, BLOCK[i].words);
    set_cell("ROOM_PIC", 5);
    for (i = 0; ZERO[i]; i++) set_cell(ZERO[i], 0);
    /* the module's own cells sit inside the technical block in the original */
    V_KOGK_KIN = 0;
    memset(T_BK, 0, sizeof(T_BK));
    H_BK_SENSHI = H_BK_MAHO = H_BK_SYAKOH = H_BK_KAJI = 0;
    items_para_clear();                 /* the item text buffers live in items.c */
}

/* Save data (savedata.c, Mr Teal): the cells that sit inside the technical block (PARA_TECHVALUE, 45 words from H_SENSHI) in
 * the original and that this module keeps itself: word 16 V_KOGK_KIN, 29..40 T_BK_*, 41..44 H_BK_*. NULL for any other word. */
s16 *pcalc_hidden_cell(int tech_word)
{
    if (tech_word == 16) return &V_KOGK_KIN;
    if (tech_word >= 29 && tech_word <= 40) return &T_BK[tech_word - 29];
    if (tech_word == 41) return &H_BK_SENSHI;
    if (tech_word == 42) return &H_BK_MAHO;
    if (tech_word == 43) return &H_BK_SYAKOH;
    if (tech_word == 44) return &H_BK_KAJI;
    return NULL;
}
