# BLU_Forever

## Development Status — Halted

Operator directive 2026-12-04: development in this repository is halted.
`rgxmods/warcraft/BLU` is the only active development repository for Retail,
WoW Forever, Classic Era, Anniversary, and Mists Classic.

Do not create new issues, task branches, implementation merge requests, version
bumps, tags, or releases here. Track and implement every Forever bug, feature,
research item, compatibility change, and validation result in canonical BLU.
Each outstanding legacy issue must have a canonical BLU destination before it
is closed or moved.

This status supersedes every older fork-development, porting, testing, or
release instruction in this repository. No existing document, previous release,
or historical approval authorizes new work here.

## Permitted Use

- Read this repository as historical source and release provenance.
- Use pinned commits when comparing legacy behavior, SavedVariables, package
  inventories, or migration fixtures.
- Preserve every commit, tag, release, distribution identifier, and legacy
  `BLUForeverDB` payload. Do not rewrite history, archive the project, delete
  source, or change listings without a separate explicit operator decision.
- Do not use this checkout as the implementation baseline or copy its runtime
  over canonical BLU's shared runtime.

The TOC, XML, README, and source files remain useful historical evidence. Their
runtime facts are not instructions to resume fork development.

## Canonical Direction

Use `rgxmods/warcraft/BLU` and follow its `AGENTS.md`, flavor contract, and
client-specific manifests. Framework reusable game-event detection and
lifecycle belong in `rgxmods/warcraft/RGX-Framework`; BLU consumer modules keep
only sound policy, settings, and presentation.

For WoW API research, follow canonical BLU's **WoW Skills And API Evidence**
section. The Framework's harness-neutral packs live in its `skills/` directory
and can be read directly as `SKILL.md` plus `references/`; harness installation
is optional. `skills/README.md` owns the pack inventory and coverage gaps, and
`docs/MAINTAINER-CONTRACT.md` owns the `.reference/` evidence process.
