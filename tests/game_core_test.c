#include "game.h"

#include <assert.h>
#include <stdio.h>

static void test_new_game_state(void)
{
    PM2GameState game;
    pm2_game_new(&game, 1u);
    assert(game.birth_date.year == 1200u);
    assert(game.birth_date.month == 4u);
    assert(game.birth_date.day == 2u);
    assert(game.current_date.year == 1210u);
    assert(game.current_date.month == 4u);
    assert(game.current_date.day == 2u);
    assert(game.age == 10u);
    assert(game.gold == 500);
    assert(game.stamina == 1 && game.strength == 1);
    assert(game.intelligence == 1 && game.dignity == 1);
    assert(game.charm == 1 && game.morals == 1 && game.faith == 1);
    assert(game.sensitivity == 1 && game.karma == 0 && game.stress == 0);
    assert(game.next_activity_date.day == 3u);
}

static void test_first_period_and_housework(void)
{
    PM2GameState game;
    PM2Date start, end;
    pm2_game_new(&game, 0x1234u);

    assert(pm2_game_get_period(&game, &start, &end));
    assert(start.year == 1210u && start.month == 4u && start.day == 3u);
    assert(end.year == 1210u && end.month == 4u && end.day == 10u);

    assert(pm2_game_run_housework_period(&game));
    assert(game.last_period_start.day == 3u && game.last_period_end.day == 10u);
    assert(game.last_calendar_days == 8u);
    assert(game.last_work_days == 7u);
    assert(game.last_success_days == 0u); /* initial stamina is below threshold 5 */
    assert(game.stress == 7);
    assert(game.sensitivity == 0);
    assert(game.last_stress_delta == 7);
    assert(game.last_sensitivity_delta == -1);
    assert(game.gold == 500); /* home help is unpaid */
    assert(game.current_date.year == 1210u && game.current_date.month == 4u);
    assert(game.current_date.day == 11u);
    assert(game.periods_completed == 1u && game.housework_runs == 1u);
    assert(game.temperament >= 1 && game.temperament <= 8);
    assert(game.cleaning >= 1 && game.cleaning <= 8);
    assert(game.cooking >= 1 && game.cooking <= 8);

    assert(pm2_game_get_period(&game, &start, &end));
    assert(start.day == 11u && end.day == 20u);
}

static void test_period_progression_and_calendar_rollover(void)
{
    PM2GameState game;
    PM2Date start, end;
    pm2_game_new(&game, 1u);
    assert(pm2_game_run_housework_period(&game)); /* 3-10 April */
    assert(pm2_game_run_housework_period(&game)); /* 11-20 April */
    assert(game.current_date.month == 4u && game.current_date.day == 21u);
    assert(pm2_game_get_period(&game, &start, &end));
    assert(start.day == 21u && end.day == 30u);
    assert(pm2_game_run_housework_period(&game)); /* 21-30 April */
    assert(game.current_date.year == 1210u);
    assert(game.current_date.month == 5u && game.current_date.day == 1u);
    assert(game.periods_completed == 3u);
    assert(pm2_game_get_period(&game, &start, &end));
    assert(start.year == 1210u && start.month == 5u && start.day == 1u);
    assert(end.month == 5u && end.day == 10u);
}

static void test_date_calendar(void)
{
    PM2Date date;
    assert(pm2_date_month_days(1210u, 2u) == 28u);
    assert(pm2_date_month_days(1200u, 2u) == 29u);
    date.year = 1210u; date.month = 4u; date.day = 4u;
    assert(pm2_date_weekday(date) == 0u); /* Sunday according to source calendar */
    date.year = 1210u; date.month = 4u; date.day = 3u;
    assert(pm2_date_weekday(date) != 0u);
}

int main(void)
{
    test_new_game_state();
    test_first_period_and_housework();
    test_period_progression_and_calendar_rollover();
    test_date_calendar();
    puts("game_core_test: all gameplay behavior tests passed");
    return 0;
}
