// A deterministic smoke script over the room gameplay state machine (#195).
//
// The script lives in the SDL-free core, next to the rules it checks, so the
// #195 acceptance facts -- move, contact damage, enemy death, a tear fired and
// removed at a wall, pickup, death and a clean restart -- are checkable with no
// window, no sound card, no install and no game bytes. `isaec_window smoke`
// draws what this reports and writes the evidence; the unit tests drive it
// directly.
//
// There is no clock and no entropy source anywhere in this unit. A phase ends on
// the tick whose observed state satisfies it, and the input for a phase is
// scripted, so replaying the script from `RoomGame::reset()` produces the same
// check names, the same detail strings and the same tick count every time.
//
// The phases, in order, and the check each one emits:
//   move       -> player_moved
//   damage     -> player_damaged
//   kill_enemy -> enemy_died
//   wall_tear  -> tear_fired_and_removed
//   pickup     -> pickup_collected
//   die        -> player_died
//   restart    -> restart_clean
// The order above is the phase order and therefore the check order; a check is
// recorded on the tick its phase completes, or as a failure if the tick cap is
// reached first.

#ifndef ISAEC_ENGINE_SMOKE_RUN_HPP
#define ISAEC_ENGINE_SMOKE_RUN_HPP

#include <string>
#include <vector>

#include "isaec/engine/room_game.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

// The state machine has nothing to seed: every rule is a fixed constant and
// every input is scripted, so a run cannot vary between two executions. The
// constant is fixed by construction at 0 and is unused by the script; it exists
// so the evidence header can name the seed the run was built with.
inline constexpr u64 kSmokeSeed = 0;

// Upper bound on the ticks a run may take. The scripted pass finishes far
// inside this; the cap is what turns "a rule never fired" into a named failure
// instead of a loop that never ends.
inline constexpr u64 kSmokeTickCap = 1200;

// One named assertion. `detail` carries the observed values against the
// expected ones and is deliberately free of addresses, pointers and timestamps,
// so two runs of the same script produce identical text.
struct SmokeCheck {
    std::string name;
    bool passed = false;
    std::string detail;
};

// The outcome of a whole run. `failed` is the first check that failed, and `ok`
// is true only when every check passed and the script reached the clean
// restart state.
struct SmokeResult {
    bool ok = false;
    std::vector<SmokeCheck> checks;
    std::string failed;
    u64 ticks = 0;
};

// Drives one `RoomGame` through the scripted phases. The caller owns the game
// and the geometry and runs the tick loop:
//
//   while (!run.finished()) {
//       const GameInput input = run.next();
//       run.after_tick(game.tick(input, geometry));
//   }
//
// `after_tick` is where the script observes the state, so a caller that skips a
// tick cannot silently pass a phase.
class SmokeRun {
public:
    explicit SmokeRun(RoomGame& game, const RoomGeometry& geometry);

    // The input for the next tick. A finished run returns a default (idle,
    // unfired) input so a caller's loop cannot keep acting after the end.
    GameInput next();

    // Observe the tick that was just taken and advance the script if the
    // current phase is satisfied.
    void after_tick(const GameEvents& events);

    // True once the final check has been recorded, whether it passed or the
    // tick cap ended the run.
    bool finished() const;

    const SmokeResult& result() const;

private:
    enum class Phase : u8 {
        move = 0,
        damage,
        kill_enemy,
        wall_tear,
        pickup,
        die,
        restart,
        done,
    };

    void step();
    void enter(Phase phase);
    void finish();
    void record(const char* name, bool passed, std::string detail);

    // The check the current phase emits. A phase that never completes is failed
    // under this name, so the tick cap always blames the rule being awaited.
    const char* check_name() const;

    RoomGame& game_;
    const RoomGeometry& geometry_;
    Phase phase_ = Phase::move;

    SmokeResult result_{};
    u64 ticks_ = 0;

    // The wall_tear phase is the one phase with a shape: one tick moving up to
    // aim the facing, then the trigger held until a tear actually leaves (the
    // kill_enemy phase ends with a cooldown pending, so the first fire tick can
    // be a no-op), then a wait for the room's tear list to empty.
    u8 wall_step_ = 0;
    u32 tears_before_fire_ = 0;
    u32 tears_fired_before_ = 0;
    u32 enemy_hits_at_wall_ = 0;

    // Events are one-tick facts, so the script keeps the ones a check needs to
    // report as observed rather than guessed from the state.
    bool enemy_died_seen_ = false;
    bool player_died_seen_ = false;
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_SMOKE_RUN_HPP
