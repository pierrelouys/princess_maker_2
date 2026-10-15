#ifndef PM2_GAME_H
#define PM2_GAME_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct PM2Date {
    unsigned year;
    unsigned month;
    unsigned day;
} PM2Date;

typedef struct PM2GameState {
    PM2Date birth_date;
    PM2Date current_date;
    PM2Date next_activity_date;
    PM2Date last_period_start;
    PM2Date last_period_end;

    unsigned age;
    int gold;

    int stamina;
    int strength;
    int intelligence;
    int dignity;
    int charm;
    int morals;
    int faith;
    int karma;
    int sensitivity;
    int stress;

    int combat;
    int attack;
    int magic;
    int magic_power;
    int anti_magic;
    int etiquette;
    int art;
    int conversation;
    int cooking;
    int cleaning;
    int temperament;
    int father_relation;

    uint32_t rng_state;
    unsigned periods_completed;
    unsigned housework_runs;
    unsigned last_calendar_days;
    unsigned last_work_days;
    unsigned last_success_days;
    int last_stress_delta;
    int last_sensitivity_delta;
} PM2GameState;

/* Initialise the source-derived opening state for a new game. */
void pm2_game_new(PM2GameState *game, uint32_t seed);

/* Get the next scheduled ten-day period, clipped to the end of the month. */
int pm2_game_get_period(const PM2GameState *game, PM2Date *start, PM2Date *end);

/* Run the source-referenced "help at home" job for the next scheduled period. */
int pm2_game_run_housework_period(PM2GameState *game);

/* Date helpers used by UI and tests. Sunday is 0, Monday is 1, etc. */
unsigned pm2_date_weekday(PM2Date date);
unsigned pm2_date_month_days(unsigned year, unsigned month);

#ifdef __cplusplus
}
#endif

#endif
