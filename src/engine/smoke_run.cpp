#include "isaec/engine/smoke_run.hpp"

#include <cstdio>
#include <cstddef>
#include <string>
#include <utility>

namespace isaec::engine {

namespace {

// The script's inputs. They are the same shapes the walk scene builds from the
// keyboard, but fixed: a phase either walks along one axis, holds the trigger,
// or does nothing at all.
GameInput idle_input() { return GameInput{}; }

GameInput move_input(f32 x, f32 y) {
    GameInput input;
    input.move = SandboxMove{x, y};
    return input;
}

GameInput fire_input() {
    GameInput input;
    input.fire = true;
    return input;
}

// Two decimals, fixed: the same float always formats to the same text, which is
// what lets a test compare two runs' details byte for byte.
std::string px(f32 value) {
    char text[32];
    std::snprintf(text, sizeof text, "%.2f", static_cast<double>(value));
    return text;
}

std::string flag(bool value) { return value ? "1" : "0"; }

// The script emits exactly this many checks when it reaches the clean restart.
constexpr std::size_t kCheckCount = 7;

}  // namespace

SmokeRun::SmokeRun(RoomGame& game, const RoomGeometry& geometry)
    : game_(game), geometry_(geometry) {
    // Precondition, enforced by refusal rather than assumed: the phases below
    // own the whole attempt, so the game must be fresh (`ticks == 0`). The hole
    // this closes was measured: 50 idle warmup ticks leave one contact of damage
    // behind, `player_damaged` then reports that inherited damage as a pass, and
    // the run reported `ok == true` in 320 ticks on a slice it never drove from
    // the start. A refused run emits this check and nothing else, so it cannot
    // also emit a passing `player_damaged`, and `failed` names the precondition
    // instead of blaming a phase that never ran.
    if (game_.ticks != 0) {
        record("game_is_fresh", false,
               "game.ticks " + std::to_string(game_.ticks) +
                   " (want 0): construct the script over a freshly reset RoomGame");
        finish();
        return;
    }
    enter(Phase::move);
}

GameInput SmokeRun::next() {
    if (finished()) return GameInput{};

    switch (phase_) {
        case Phase::move:
            // +x is right, and facing follows the dominant axis, so the tear the
            // kill_enemy phase fires later travels right without a second turn.
            return move_input(1.0f, 0.0f);
        case Phase::damage:
            // Idle: the enemy chases, so the contact happens on its own.
            return idle_input();
        case Phase::kill_enemy:
            // A held trigger, no movement: the cooldown paces the tears.
            return fire_input();
        case Phase::wall_tear:
            if (wall_step_ == 0) return move_input(0.0f, -1.0f);  // aim up
            if (wall_step_ == 1) return fire_input();             // the tear tick
            return idle_input();                                  // let it fly out
        case Phase::pickup:
            return move_input(0.0f, 1.0f);  // the pickup sits below the spawn
        case Phase::die:
            return idle_input();  // the enemy does the work
        case Phase::restart:
            // Resolved at entry, so this is unreachable while unfinished.
            return idle_input();
        case Phase::done:
            break;
    }
    return GameInput{};
}

void SmokeRun::after_tick(const GameEvents& events) {
    if (finished()) return;

    ++ticks_;
    if (events.enemy_died) enemy_died_seen_ = true;
    if (events.player_died) player_died_seen_ = true;

    step();

    if (!finished() && ticks_ >= kSmokeTickCap) {
        record(check_name(), false, "tick cap 1200 reached");
        finish();
    }
}

bool SmokeRun::finished() const { return phase_ == Phase::done; }

const SmokeResult& SmokeRun::result() const { return result_; }

const char* SmokeRun::check_name() const {
    switch (phase_) {
        case Phase::move:
            return "player_moved";
        case Phase::damage:
            return "player_damaged";
        case Phase::kill_enemy:
            return "enemy_died";
        case Phase::wall_tear:
            return "tear_fired_and_removed";
        case Phase::pickup:
            return "pickup_collected";
        case Phase::die:
            return "player_died";
        case Phase::restart:
            return "restart_clean";
        case Phase::done:
            break;
    }
    return "done";
}

void SmokeRun::step() {
    switch (phase_) {
        case Phase::move:
            if (game_.player.x > game_.spawn.x) {
                record("player_moved", true,
                       "player.x " + px(game_.player.x) + " > spawn.x " +
                           px(game_.spawn.x));
                enter(Phase::damage);
            }
            break;

        case Phase::damage:
            if (game_.damage_taken >= 1) {
                const bool passed = game_.health == kPlayerHealth - kContactDamage &&
                                    game_.damage_taken == 1;
                record("player_damaged", passed,
                       "health " + std::to_string(game_.health) + " (want " +
                           std::to_string(kPlayerHealth - kContactDamage) +
                           "), damage_taken " + std::to_string(game_.damage_taken) +
                           " (want 1)");
                enter(Phase::kill_enemy);
            }
            break;

        case Phase::kill_enemy:
            if (!game_.enemy.alive) {
                const bool passed = game_.enemy.health == 0 &&
                                    game_.enemy_hits >= static_cast<u32>(kEnemyHealth) &&
                                    enemy_died_seen_;
                record("enemy_died", passed,
                       "enemy.health " + std::to_string(game_.enemy.health) +
                           " (want 0), enemy_hits " + std::to_string(game_.enemy_hits) +
                           " (want >= " + std::to_string(kEnemyHealth) +
                           "), enemy_died event " + flag(enemy_died_seen_));
                enter(Phase::wall_tear);
            }
            break;

        case Phase::wall_tear:
            if (wall_step_ == 0) {
                // The aim tick is done; remember what was in flight before the
                // trigger is held, so the check can prove the count grew.
                wall_step_ = 1;
                tears_before_fire_ = static_cast<u32>(game_.tears.size());
                tears_fired_before_ = game_.tears_fired;
            } else if (wall_step_ == 1) {
                // The trigger stays held only until a tear actually leaves: the
                // kill_enemy phase ends with a cooldown pending, so the very
                // next fire tick can be a no-op. Releasing on the firing tick
                // still fires exactly one tear.
                if (game_.tears_fired > tears_fired_before_) wall_step_ = 2;
            } else if (game_.tears.empty()) {
                // Exactly one tear per firing: the 15-tick cooldown makes a
                // second impossible, so "+1" is an equality and not a lower
                // bound. `tears_before_fire_` is asserted with it, so the
                // "(want 0)" in the detail is true of both ends of the arrow.
                const bool passed = game_.tears_fired == tears_fired_before_ + 1 &&
                                    tears_before_fire_ == 0 &&
                                    game_.enemy_hits == enemy_hits_at_wall_;
                record("tear_fired_and_removed", passed,
                       "tears_fired " + std::to_string(tears_fired_before_) + " -> " +
                           std::to_string(game_.tears_fired) + " (want +1), tears in flight " +
                           std::to_string(tears_before_fire_) + " -> " +
                           std::to_string(game_.tears.size()) + " (want 0), enemy_hits " +
                           std::to_string(enemy_hits_at_wall_) + " -> " +
                           std::to_string(game_.enemy_hits) + " (want unchanged)");
                enter(Phase::pickup);
            }
            break;

        case Phase::pickup:
            if (game_.pickups_collected == 1) {
                record("pickup_collected", game_.pickup.taken,
                       "pickup.taken " + flag(game_.pickup.taken) +
                           " (want 1), pickups_collected " +
                           std::to_string(game_.pickups_collected) + " (want 1)");
                enter(Phase::die);
            }
            break;

        case Phase::die:
            if (game_.phase == GamePhase::dead) {
                const bool passed =
                    game_.health == 0 && game_.damage_taken >= static_cast<u32>(kPlayerHealth) &&
                    player_died_seen_;
                record("player_died", passed,
                       "health " + std::to_string(game_.health) + " (want 0), damage_taken " +
                           std::to_string(game_.damage_taken) + " (want >= " +
                           std::to_string(kPlayerHealth) + "), player_died event " +
                           flag(player_died_seen_));
                enter(Phase::restart);
            }
            break;

        case Phase::restart:
            // Resolved at entry, so this is unreachable while unfinished.
            break;

        case Phase::done:
            break;
    }
}

void SmokeRun::enter(Phase phase) {
    phase_ = phase;

    switch (phase) {
        case Phase::wall_tear:
            // The dead enemy must stay un-hittable: that is the "did not change"
            // half of the tear check, measured from here.
            wall_step_ = 0;
            enemy_hits_at_wall_ = game_.enemy_hits;
            break;

        case Phase::die:
            // The earlier phases spent health, so death is measured from a
            // fresh room: six contacts from full, not a guessed remainder.
            game_.reset(geometry_);
            player_died_seen_ = false;
            break;

        case Phase::restart:
            // A restart is a rule of its own, and it is observable without a
            // tick: reset() must leave nothing of the previous attempt behind.
            game_.reset(geometry_);
            record("restart_clean",
                   game_.phase == GamePhase::playing && game_.health == kPlayerHealth &&
                       game_.enemy.health == kEnemyHealth && game_.enemy.alive &&
                       !game_.pickup.taken && game_.tears.empty() && game_.ticks == 0 &&
                       game_.tears_fired == 0 && game_.enemy_hits == 0 &&
                       game_.pickups_collected == 0 && game_.damage_taken == 0,
                   "phase playing (want 1), health " + std::to_string(game_.health) +
                       " (want " + std::to_string(kPlayerHealth) + "), enemy.health " +
                       std::to_string(game_.enemy.health) + " (want " +
                       std::to_string(kEnemyHealth) + "), enemy.alive " +
                       flag(game_.enemy.alive) + ", pickup.taken " +
                       flag(game_.pickup.taken) + ", tears " +
                       std::to_string(game_.tears.size()) + " (want 0), ticks " +
                       std::to_string(game_.ticks) + " (want 0), counters " +
                       std::to_string(game_.tears_fired) + "/" +
                       std::to_string(game_.enemy_hits) + "/" +
                       std::to_string(game_.pickups_collected) + "/" +
                       std::to_string(game_.damage_taken) + " (want all 0)");
            finish();
            break;

        case Phase::move:
        case Phase::damage:
        case Phase::kill_enemy:
        case Phase::pickup:
        case Phase::done:
            break;
    }
}

void SmokeRun::finish() {
    phase_ = Phase::done;
    result_.ticks = ticks_;
    // "Reached the clean state" is part of the result: a run that stopped early
    // has fewer checks, so it can never be ok even with no failure recorded.
    result_.ok = result_.failed.empty() && result_.checks.size() == kCheckCount;
}

void SmokeRun::record(const char* name, bool passed, std::string detail) {
    SmokeCheck check;
    check.name = name;
    check.passed = passed;
    check.detail = std::move(detail);
    if (!check.passed && result_.failed.empty()) result_.failed = check.name;
    result_.checks.push_back(std::move(check));
}

}  // namespace isaec::engine
