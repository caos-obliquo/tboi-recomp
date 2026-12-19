# HANDOFF — current state (2026-12-19)

**Project pivot:** the active direction is a **private/local, BO2-mac-style
static recompilation** of the owner's own Steam `isaac-ng.exe` to Android arm64.
The clean-room playable-slice engine in this repository is **parked** as
fallback/reference. Public repo remains GPL-3.0-only clean-room: no Nicalis
code, assets, game data, lifted/recompiled output may be committed here.

## Read these first

- [`docs/static-recomp-plan.md`](docs/static-recomp-plan.md) — active direction
  (public-safe plan: boundary, binary facts, phases, Phase 1 go/no-go, budget,
  fresh-chat kickoff prompt).
- [`docs/HANDOFF.md`](docs/HANDOFF.md) — parked clean-room technical ledger;
  technical findings preserved, M0–M4 work historical/reference.
- [`docs/playable-slice-plan.md`](docs/playable-slice-plan.md) — parked
  clean-room historical plan.
- [`MAP.md`](MAP.md), [`PROGRESS.md`](PROGRESS.md) — repo map and parked
  clean-room baseline.
- Local/private planning files (ignored, not in this public repo):
  `.swarm/handoff-static-recomp.md` and `.swarm/static-recomp-plan.md`, when
  present.

## Current next step

Run only **Phase 1 F1.1 (binary inventory)** as a bounded report, using the
kickoff prompt in [`docs/static-recomp-plan.md`](docs/static-recomp-plan.md).
Budget is **$0** until Phase 1 F1.4 passes. Do not commit private/recompiled
artifacts or Nicalis-derived material here.

## Archive note

This root file previously held a stale 2026-11/12 session handoff for the
renderer/blend-mode probe (#5, `glBlendFunc` epoxy dispatch, PR #144). That
session is historical; its content is preserved in git history and summarized in
[`docs/HANDOFF.md`](docs/HANDOFF.md). This file is now a short current redirect.
