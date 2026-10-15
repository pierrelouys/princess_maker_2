#include "game.h"

#include <stddef.h>
#include <string.h>

static int is_leap_year(unsigned year)
{
    return (year % 4u == 0u && year % 100u != 0u) || (year % 400u == 0u);
}

unsigned pm2_date_month_days(unsigned year, unsigned month)
{
    static const unsigned char days[12] = {
        31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31
    };

    if (month < 1u || month > 12u) return 0u;
    if (month == 2u && is_leap_year(year)) return 29u;
    return days[month - 1u];
}

static int date_valid(PM2Date date)
{
    unsigned month_days = pm2_date_month_days(date.year, date.month);
    return month_days != 0u && date.day >= 1u && date.day <= month_days;
}

static int date_compare(PM2Date a, PM2Date b)
{
    if (a.year != b.year) return a.year < b.year ? -1 : 1;
    if (a.month != b.month) return a.month < b.month ? -1 : 1;
    if (a.day != b.day) return a.day < b.day ? -1 : 1;
    return 0;
}

static void date_add_day(PM2Date *date)
{
    if (++date->day > pm2_date_month_days(date->year, date->month)) {
        date->day = 1u;
        if (++date->month > 12u) {
            date->month = 1u;
            ++date->year;
        }
    }
}

unsigned pm2_date_weekday(PM2Date date)
{
    static const unsigned short days_before_month[12] = {
        0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334
    };
    unsigned prior_year;
    unsigned day_of_year;

    if (!date_valid(date)) return 0u;
    prior_year = date.year - 1u;
    day_of_year = (unsigned)days_before_month[date.month - 1u] + date.day;
    if (date.month > 2u && is_leap_year(date.year)) ++day_of_year;

    /* Mirrors the calendar calculation in the supplied PC-9801 source. */
    return (prior_year + prior_year / 4u - prior_year / 100u +
            prior_year / 400u + day_of_year) % 7u;
}

static unsigned age_at(PM2Date birth, PM2Date now)
{
    unsigned age;
    if (date_compare(now, birth) < 0) return 0u;
    age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
        if (age > 0u) --age;
    }
    return age;
}

static unsigned random_bounded(PM2GameState *game, unsigned max_value)
{
    /* Deterministic, portable substitute for RANDAM/IRAND999X. */
    game->rng_state = game->rng_state * 1664525u + 1013904223u;
    if (max_value == 0u) return 0u;
    return game->rng_state % (max_value + 1u);
}

static void increment_capped(int *value, int cap)
{
    if (*value < cap) ++*value;
}

void pm2_game_new(PM2GameState *game, uint32_t seed)
{
    if (game == NULL) return;
    memset(game, 0, sizeof(*game));

    game->birth_date.year = 1200u;
    game->birth_date.month = 4u;
    game->birth_date.day = 2u;
    game->current_date.year = 1210u;
    game->current_date.month = 4u;
    game->current_date.day = 2u;
    game->next_activity_date = game->current_date;
    date_add_day(&game->next_activity_date);
    game->age = age_at(game->birth_date, game->current_date);
    game->gold = 500;

    /* PARAINIT.TXT initialises these to the birthday-sign table's value 1. */
    game->stamina = 1;
    game->strength = 1;
    game->intelligence = 1;
    game->dignity = 1;
    game->charm = 1;
    game->morals = 1;
    game->faith = 1;
    game->sensitivity = 1;

    game->combat = 1;
    game->attack = 1;
    game->magic = 1;
    game->magic_power = 1;
    game->anti_magic = 1;
    game->etiquette = 1;
    game->art = 1;
    game->conversation = 1;
    game->cooking = 1;
    game->cleaning = 1;
    game->temperament = 1;

    game->rng_state = seed != 0u ? seed : 0x504D3201u;
}

int pm2_game_get_period(const PM2GameState *game, PM2Date *start, PM2Date *end)
{
    PM2Date period_start;
    PM2Date period_end;
    unsigned period_limit;

    if (game == NULL || start == NULL || end == NULL ||
        !date_valid(game->next_activity_date)) return 0;

    period_start = game->next_activity_date;
    period_limit = ((period_start.day - 1u) / 10u + 1u) * 10u;
    if (period_limit > pm2_date_month_days(period_start.year, period_start.month))
        period_limit = pm2_date_month_days(period_start.year, period_start.month);

    period_end.year = period_start.year;
    period_end.month = period_start.month;
    period_end.day = period_limit;
    if (period_end.day < period_start.day) return 0;

    *start = period_start;
    *end = period_end;
    return 1;
}

int pm2_game_run_housework_period(PM2GameState *game)
{
    PM2Date start;
    PM2Date end;
    PM2Date day;
    unsigned initial_stress;
    unsigned initial_sensitivity;
    unsigned calendar_days = 0u;
    unsigned work_days = 0u;
    unsigned successes = 0u;

    if (game == NULL || !pm2_game_get_period(game, &start, &end)) return 0;

    initial_stress = (unsigned)game->stress;
    initial_sensitivity = (unsigned)game->sensitivity;
    game->last_period_start = start;
    game->last_period_end = end;

    day = start;
    while (date_compare(day, end) <= 0) {
        game->current_date = day;
        game->age = age_at(game->birth_date, day);
        ++calendar_days;

        /* JOB000.TXT skips Sundays (VAL_WEEK == 0). */
        if (pm2_date_weekday(day) != 0u) {
            game->temperament += (int)random_bounded(game, 1u);
            if (game->temperament > 999) game->temperament = 999;

            game->father_relation += (int)random_bounded(game, 1u);
            if (game->father_relation > 100) game->father_relation = 100;

            game->cleaning += (int)random_bounded(game, 1u);
            game->cooking += (int)random_bounded(game, 1u);

            game->sensitivity -= 2;
            if (game->sensitivity < 0) game->sensitivity = 0;
            increment_capped(&game->stress, 999);
            ++work_days;

            /* IRAND999X(B_STRESS) returns a value in [0, B_STRESS]. */
            if (game->stamina - (int)random_bounded(game, (unsigned)game->stress) >= 5)
                ++successes;
        }
        date_add_day(&day);
    }

    game->current_date = day;
    game->age = age_at(game->birth_date, day);
    game->next_activity_date = day;
    game->last_calendar_days = calendar_days;
    game->last_work_days = work_days;
    game->last_success_days = successes;
    game->last_stress_delta = game->stress - (int)initial_stress;
    game->last_sensitivity_delta = game->sensitivity - (int)initial_sensitivity;
    ++game->periods_completed;
    ++game->housework_runs;
    return 1;
}
