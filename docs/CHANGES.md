# v1.3.0 - 2026-12-01

- Combat now uses centered pill sub-category buttons above the description instead of Back/Next: Combat, Offensive, Defensive, Targets, Raid/Dungeon, and Music. Clicking a chip switches page; selections, volumes and cooldowns are unchanged.
- Main tab buttons have stronger cut corners and complete active/hover outlines. The two-column, two-row management block, divider, and four-column, three-row event block are preserved.
- Requires RGX-Framework 2.24.1 for centered pill navigation and complete cut-corner highlights.

# v1.2.0 - 2026-12-01

- Combat is now paged: Back/Next navigation covers every real combat trigger, including Power Infusion and interrupts, with the combat music track on its own page. Selections, volumes and per-trigger cooldowns persist across pages and reloads.
- Professions is the first button in a new third event row, with sounds for profession skill-ups and newly learned recipes or patterns. The two management columns keep their existing two-row layout and divider.
- Requires RGX-Framework 2.23.0 for the new combat and profession callbacks.

# v1.1.18 - 2026-11-30

- Refresh external sound packs alongside custom sounds. Missing custom files no longer leave invalid entries in the saved profile.
- The custom sound dialog, list, and Sound Channel menu follow the active theme. Long paths fit in their rows and remain visible on hover.
- With RGX-Framework 2.22.0, square cards and headers use one-physical-pixel borders, and Channel Volume uses the full row width with Reset next to the value.

# v1.1.17 - 2026-11-22

- Fresh installs now include `sounds\user` for custom audio. The release workflow uses the corrected framework packager.
- The missing-file message points at that same shipped folder. The separate `BLU_Sounds` folder and legacy paths keep working.

# v1.1.16 - 2026-11-19

- Forever Legacy task sounds work: completing a task, and task progress, play the sounds picked for them (they were not connected to the framework's achievement callbacks).

# v1.1.15 - 2026-11-18

- Custom sounds have a folder updates never touch: create `Interface\AddOns\BLU_Sounds\` beside the addon folder and put your .ogg, .mp3 or .wav files there. Updates never touch it, files named custom01 to custom99 appear on their own, and a name you add is looked for there first. `/blu folder` shows the folder and what was found. The not-found message and the Add Custom Sound dialog say where to put files and that a full game restart is needed. Older folders keep working.
- BLU's sounds are in folders: `sounds\wow_default` (the game's own sounds), `sounds\game` (sounds from other games) and an empty `sounds\user` for your own files. `BLU_Sounds` beside the addon stays the folder updates never touch; BLU looks in both.
- Typing a custom sound's name is forgiving: the extension can be left off, wrong or doubled (Windows hides extensions), spaces, underscores and hyphens count as the same, files in subfolders of `BLU_Sounds` are found by name, and a pasted full path works.
- Removing a custom sound updates every page at once, including each event's sound list.
- BLU follows the RGX-Framework theme override (beta, off by default): while it is on, BLU's options take the framework's main colour and palette, and change as soon as the theme changes, without a reload. With it off BLU looks exactly as before. Requires RGX-Framework 2.19.0.
- Death sounds play: your death, party, raid and other-player deaths now play the sound picked on the Hardcore page (they played nothing before), once per death, and the Hardcore switch turns them all off.

# v1.1.14 - 2026-11-10

- Internal: every timer now runs through the RGX-Framework timer API (RGX:After). No behaviour changes.

# v1.1.13 - 2026-11-07

- Nine more Warcraft III soundtrack tracks join the Warcraft III Music pack, each with Low/Medium/High volume: The Lich King's Theme, Reign of Chaos Main Theme, Frozen Throne Main Theme, Blood Elf Theme, Heroic Victory, Dark Victory, Tragic Confrontation, Pursuit Theme and the Human Theme. They were picked as the most recognisable tracks of the game (no public play-count ranking exists); the pack now has 21 tracks.

# v1.1.12 - 2026-11-07

- Combat music restarts line up with the track now: the Warcraft III tracks used lengths rounded down by up to a second, so a long fight restarted the track early and cut its last moments off (or left a gap). They now use the exact length of each file, restart within a fraction of a second of the end, and let the finishing track end naturally instead of stopping it.

# v1.1.11 - 2026-11-06

- Adding a sound by name no longer searches other addons' folders or guesses at similar names. BLU looks in its own documented folders (user\sounds and friends), then at sounds already registered in BLU by exact name; anything else needs its full path. When a name cannot be found, BLU says where to put the file and that new files need a full game restart.
- The Appearance Collected sound now listens for the game's transmog events directly as well as through the framework, so it plays even when the framework collectibles module is not loaded. Use /blu debug to see each appearance event and why a sound was or was not played.

# v1.1.10 - 2026-11-06

- Chat messages no longer show two BLU prefixes ("[BLU] BLU: Options cannot be opened in combat..."). Every BLU chat line now has exactly one.
- Combat music restarts are seamless: when a long fight outlasts the track and it starts over, the ambience is left muted and the zone music is not stopped again, so the restart no longer hitches the sound engine.

# v1.1.9 - 2026-11-06

- BLU now finds your sounds where the documentation says it does. Files in BLU's own user folders (user\sounds and user) are picked up automatically when named custom01, sound01, usersound01 or blu_custom01 (up to 99).
- Adding a sound by name now also searches the sound folders of every other installed addon (sound packs and media addons first), not only BLU's own folders. The search is bounded so it cannot stall the game, and a full Interface\AddOns path still works for sounds in unusual folders.

# v1.1.8 - 2026-11-06

- Removed the user sound manifest tool and the BLU_UserSounds companion-addon support added in the previous release. BLU is back to finding user sounds the way it did before, with no scripts or generated files.

# v1.1.6 - 2026-11-06

- Combat music keeps playing for the whole fight: when a track ends while you are still in combat it starts again, and leaving combat stops it. Before, a long fight outlasted the track and the music just stopped. (Only music-length tracks are restarted.)

# v1.1.5 - 2026-11-06

- New Loot tab with Item Looted and Appearance Collected sounds (both start as None).
- Honor tab: Honor Gained and PvP Victory sounds.
- The Legacy tab labels its sounds Task Complete and Task Progress (Forever has no achievements).
- New Warcraft III Music sound pack: 12 tracks, each with Low, Medium and High volume variants. Pick them under Combat > Combat Music Track or for any other sound. (After updating, fully quit and relaunch WoW so the new sound files load.)
- Combat music starts when combat starts and stops when it ends, for any sound, on the Music channel.
- Dropdown menus: the Play button stays inside the menu row, and menus use BLU's colours (the menu background needs RGX-Framework 2.14.2). The Test button goes back from Stop to Play when the sound ends.
- Volume sliders keep their position after loading, resizing or reloading; the Channel Volume slider re-reads the game volume each time the General page opens.
- General page cards: section headers use the same fill and border as the card.
- Minimap icon: hiding it with Ctrl+Right-click or /blu icon now updates the saved setting and the options checkbox together, so the setting stays in step across clicks and reloads.

# v1.1.5-beta.7 - 2026-11-05

- Dropdown menus now use BLU's own colours: the list background and border, and the Play button, match the rest of BLU (needs RGX-Framework 2.14.2 for the menu background).
- General page cards: the section header now uses the same fill and border as the card and controls instead of a separate cyan frame.

# v1.1.5-beta.6 - 2026-11-05

- Volume sliders keep their position: the per-sound Low/Medium/High slider redraws from its current width whenever the page is shown or resized, instead of staying where it was first drawn.
- The Channel Volume slider re-reads the WoW volume each time the General page is shown, so it matches the game's own setting after a reload.

# v1.1.5-beta.5 - 2026-11-05

- The Test button on sound dropdowns goes back from Stop to Play when the sound ends.
- Legacy tab: sounds are now labelled Task Complete and Task Progress (Forever has no achievements).

# v1.1.5-beta.4 - 2026-11-05

- Sound dropdowns: the Play button uses the shared themed button and stays inside the menu row. With RGX-Framework 2.14.1 the menu frame also uses the BLU theme instead of the default Blizzard border.
- Combat dropdowns use the same Play button.
- Recommended: RGX-Framework 2.14.1 or newer (2.14.0 still works, with the old menu border).

# v1.1.5-beta.3 - 2026-11-05

- New sound pack: Warcraft III Music. 12 tracks from the game's soundtrack (Battle A and B, Battle Intense A to C, Alliance Battle March, Combat 1 to 3, Doom, Illidan's Theme, Arthas' Theme), each with Low, Medium and High volume variants.
- Pick them under Combat > Combat Music Track, or for any other sound. Tracks are 1 to 2 minutes long and play once per combat.
- Adds about 14 MB to the addon.

# v1.1.5-beta.2 - 2026-11-05

- New Loot tab with Item Looted and Appearance Collected sounds (both start as None).
- Honor tab: Honor Gained and PvP Victory sounds added.
- Requires RGX-Framework 2.14.0.

# v1.1.5-beta.1 - 2026-11-05

- Combat Music Track now plays when combat starts and stops when combat ends (it ignored built-in sounds and stopped all music before).
- Fixed the stray space in the Better Level-Up! title.
- Release tooling now lists the correct WoW Forever game version on CurseForge and Wago.

# v1.1.4 - 2026-10-13

- Republish the promoted stable with a release-compatible changelog file.
- Version line only; the runtime remains the player-tested `v1.1.3-beta.38` build.
- Harden the release workflow so a changelog without bullet lines can no longer fail publication.

# v1.1.3 - 2026-10-13

- Promote the player-tested `v1.1.3-beta.38` build to stable.
- Keep the Forever-only feature inventory, layout, saved settings, and distribution IDs unchanged.
- No functional changes from the tested beta.38 runtime.

# v1.1.3-beta.37 - Unreleased test build

## Changes
- Match framework bootstrap ownership to the actual BLU_Forever addon name.
- Register late-loaded profile defaults on the existing framework DB owner, preserving saved values across switch/reset/reload.
- Test alongside the paired framework slider/control persistence fixes; no release tag created.

# v1.1.3-beta.36 - 2026-09-29

## Changes
- Added the `AGENTS.md` framework-build and interface-versioning directives.

# v1.1.3-beta.3 - 2026-09-26

## Changes
- Addon list **Category** and **Group** are now `RealmGX` instead of `RGX`, so these addons group under the RealmGX heading in the interface addon list.

# v1.1.3-beta.2 - 2026-09-26

## Changes
- Wired CurseForge project ID (Better Level Up! Forever) for tagged releases.

# v1.1.3-beta.1 - 2026-09-25

## Changes
- First packaged beta of the Forever line, built on RGX-Framework v2.7.8.
- Options grid shows only active tabs in a compact 3-column layout; Hardcore init and greyed tab rendering fixed.

# Changes

## Current Development Release

### [v1.1.2](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.1.2.md) - 2026-09-20

- Fixed the stale feature-module init list (Hardcore now initializes; removed modules no longer attempted) and hardened greyed-out tab rendering (gating re-applied at panel build, no hover brightening).

### [v1.1.1](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.1.1.md) - 2026-09-20

- Death tracker replaced by the Hardcore tab (self/party/raid/other player death sound triggers); tab grid matches Retail/Classic order with Future 2-6 restored and greyed tabs made non-clickable.

### [v1.1.0](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.1.0.md) - 2026-09-20

- Flavor capability system with greyed-out tabs for features the current client cannot fire; full BLU grid restored (Retail-only tabs grey out on Forever). New Death tracker for hardcore play: lifetime count, last death time, hardcore status, reset, and a death sound trigger.

### [v1.0.2](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.0.2.md) - 2026-09-20

- Header bar reads Better Level-Up! (Forever); left core column (General, Debug, Profiles, Sounds) restored to match Retail and Classic.

### [v1.0.1](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.0.1.md) - 2026-09-20

- Restored the Collectibles module and placeholder tab - the Forever client ships the Collections system.

### [v1.0.0](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.0.0.md) - 2026-09-20

- Initial WoW Forever build, forked from Retail BLU v8.0.8: kept Level-Up, Quest, Reputation, Honor, Combat, Loot, minimap, and profiles; removed all retail-only features (Achievements, Battle Pets, Collectibles, Delves, Housing, Prey, Renown, Trading Post).
`docs/CHANGES.md` is the canonical changelog summary for BLU.

## Current Development Release

### [v1.1.2](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.1.2.md) - 2026-09-20

- Fixed the stale feature-module init list (Hardcore now initializes; removed modules no longer attempted) and hardened greyed-out tab rendering (gating re-applied at panel build, no hover brightening).

### [v1.1.1](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.1.1.md) - 2026-09-20

- Death tracker replaced by the Hardcore tab (self/party/raid/other player death sound triggers); tab grid matches Retail/Classic order with Future 2-6 restored and greyed tabs made non-clickable.

### [v1.1.0](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.1.0.md) - 2026-09-20

- Flavor capability system with greyed-out tabs for features the current client cannot fire; full BLU grid restored (Retail-only tabs grey out on Forever). New Death tracker for hardcore play: lifetime count, last death time, hardcore status, reset, and a death sound trigger.

### [v1.0.2](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.0.2.md) - 2026-09-20

- Header bar reads Better Level-Up! (Forever); left core column (General, Debug, Profiles, Sounds) restored to match Retail and Classic.

### [v1.0.1](https://github.com/RGXMods/BLU_Forever/blob/main/docs/changelogs/1.0.1.md) - 2026-09-20

- Restored the Collectibles module and placeholder tab - the Forever client ships the Collections system.

### [v8.0.8](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.8.md) - 2026-09-20

- Added a minimap button via the RGX-Framework minimap system with BLU branding, a **Show minimap icon** toggle in the General options pane, and `/blu icon on|off`. Visibility and drag angle persist in the active profile.
- Added the WoW Forever beta interface `16001` to the TOC for clean loading during beta testing.

### [v8.0.7](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.7.md) - 2026-09-17

- Added WoW Forever Beta compatibility for build `1.60.1.69893` (Interface `120007`) while retaining Retail `120100` support.
- Validated the RGX-backed event and combat paths against the Forever client without using a hard-coded Blizzard build check.

### [v8.0.6](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.6.md) - 2026-08-22

- Updated Retail interface metadata to `120100` for WoW 12.1.0.

### [v8.0.5](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.5.md) - 2026-08-21

- Migrated Delve Companion `UNIT_AURA` registration from `BLU:RegisterEvent` to `RGX:RegisterUnitEvent("UNIT_AURA", "player", ...)`, removing the manual `unitToken` guard and aligning with the RGX-Framework event delegation pattern used by the Combat module.
- Requires RGX-Framework v2.5.1 or later.

### [v8.0.4](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.4.md) - 2026-08-13

- Fixed repeated `UNIT_AURA` errors on Midnight when `updateInfo.addedAuras` is secret. BLU no longer reads the raw aura event payload: generic proc handling comes from `RGXCombat`, while Lust/Heroism detection queries player aura state through `RGXAuras` and edge-detects gains.
- Requires RGX-Framework v2.5.1 or later.

### [v8.0.3](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.3.md) - 2026-07-03

- **New combat trigger: Lust / Heroism Sound.** Plays a dedicated sound (configurable in the Combat tab, separate from the generic proc trigger) when Bloodlust, Heroism, Time Warp, Ancient Hysteria, or Primal Rage lands on you — matched by spell ID via the `UNIT_AURA` event's `updateInfo.addedAuras` payload, not name (locale-independent).

### [v8.0.2](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.2.md) - 2026-07-03

- Fixed `LUA_WARNING: Error loading core/sounds/user_sounds_generated.lua` — the file was gitignored and never shipped in any package, so every player hit this on login.
- Fixed the Channel Volume slider not reliably restoring its visual position and looking inconsistent with the rest of the options UI — migrated to `RGX-Framework`'s `UI:CreateSlider`.
- Fixed nested-dropdown Play buttons not flipping to Stop on the first click (playback was correct; only the label lagged).
- Migrated external-sound discovery to the shared `RGXSharedMedia` framework module. `core/sounds/sharedmedia.lua` is now a ~217-line bridge that imports the framework's scan results into `BLU.SoundRegistry` and re-exports the public bridge API, with dedup-on-import so the shared registry can scan every addon folder (including BLU's own) without duplicating entries. Removes ~640 lines of duplicated local scanning.

### [v8.0.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.0.md) - 2026-06-30

- Stable BLU v8 release for WoW Retail 12.0.7.
- Ships the RGX-Framework migration for events, timers, hooks, slash commands, database/profiles, dropdowns, and combat-safe runtime paths.
- Keeps the v8 launch Combat tab focused on Combat Start, Combat End, and Combat Music.
- Fixes user custom sound discovery, fuzzy custom sound matching, User Custom Sounds table display, and combat music playback routing.

Full notes:
- [v8.0.0 changelog](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.0.md)

### [v8.0.0-alpha.2](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.0-alpha.2.md) - 2026-06-28

- User custom sound manifests now resolve through the same filename/path resolver as `/blu addcustom`.
- Short custom filenames in `BLU\\media` and `BLU\\media\\sounds` now register correctly in the combat picker.
- Profile-stored custom sound entries are normalized through the same resolver on refresh.

Full notes:
- [v8.0.0-alpha.2 changelog](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.0-alpha.2.md)

### [v8.0.0-alpha.1](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.0-alpha.1.md) - 2026-06-11

- **Framework Migration — Stages 1-5 complete.** BLU now delegates events, timers, hooks, slash commands, and database to RGX-Framework.
- Database proxy stabilization: fixed `__newindex`/`__index` metamethod guards so internal fields (`_guard`, `_raw`, `_defaults`, `_callbacks`, `_onSwitch`) never leak into profile SavedVars.
- `BLU.db` proxy must never be overwritten — removed `BLU.db = profile` from `onProfileSwitch`.
- Fixed `MergeDefaults` → `MergeTable`, `Database:InitializeDatabase()` → `Database:Init()`, `BLU.db.currentProfile` → `BLU.db:GetActiveProfile()`.
- `ResetProfile("Default")` now works — removed incorrect `PROTECTED_PROFILE` block from Reset.
- Dead code purge: removed `ResetAdvancedSettings`, `RebuildDatabase`, `GetDB`/`SetDB` shims, shadowed `ShowExportDialog`/`ShowImportDialog`/`ShowCharacterCopyDialog`, broken `ExportSettings`/`ImportSettings` (iterated proxy methods, not data), triple `PlayTestSound` definitions, shadowed `CreateHousingPanel`, empty `housing.lua`.
- All 16 direct `_G.BLUDB` references in profiles.lua now route through `GetRawDB()` helper.
- `RGX.Addon()` bootstrap passes `opts.onSwitch` through to `NewDatabase`.
- Version string in `core/core.lua` synced to `v8.0.0-alpha.1`.
- Combat panel stripped to 3 launch-ready triggers (Combat Start / Combat End / Combat Music); removed 11 placeholder triggers and paging UI.
- Quest debug-mode handlers guarded against nil/invalid quest IDs (was crashing on `QUEST_ACCEPTED`/`QUEST_TURNED_IN`).

Full notes:
- [v8.0.0-alpha.1 changelog](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/8.0.0-alpha.1.md)

## Production Releases

### [v7.1.1](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/7.1.1.md) - 2026-06-10

- Utility deduplication: removed local DeepCopy, Throttle, Debounce, SafeCall — use RGX equivalents.
- Sound muter rewritten to use `RGX:GetSound():MuteList(ids)`.

### [v7.1.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/7.1.0.md) - 2026-06-10

- Removed local `combat_protection.lua` (344 lines) → `RGX:QueueForCombat()`.
- Removed local `dropdown.lua` (252 lines) → `RGX:GetDropdowns()`.

### [v7.0.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/7.0.0.md) - 2026-06-09

- Migrated from `RGX:OpenDB` to `RGX:NewDatabase` proxy (`BLU.db`).
- Combat load screen safety — deferred registration with `C_Timer.After` + `PLAYER_REGEN_ENABLED` retry.

### [v6.5.1](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.5.1.md) - 2026-05-02

- Fixed volume sliders not appearing for BLU game sounds (Lua pattern bug in registry).
- Replaced OptionsSliderTemplate with consistent custom track-style volume control across all panels.
- Volume label (Low/Medium/High) now shows below slider on hover only.
- Single-column rows shrunk from 90px to 68px so 4 housing options fit without overlap.
- Test buttons always align to the right side of the row.
- Volume slider centered between dropdown and test button in both single and 2-column layouts.
- Volume fill/thumb uses percentage-based positioning with deferred layout fix.

Full notes:
- [v6.5.1 changelog](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.5.1.md)

### [v6.5.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.5.0.md) - 2026-04-10

- Added a real `Combat` options page with the same module toggle header pattern used by the other panels.
- Replaced the old mock combat layout with a compact 2-column trigger grid that supports 8 trigger cards per page.
- Added real placeholder combat trigger rows with nested sound selection, compact volume control, and test playback buttons.
- Added dedicated combat cue slots for `Combat Start`, `Combat End`, and `Combat Music Track`.
- Cleaned up the Combat page layout by removing extra explanatory sections that were wasting vertical space.

Full notes:
- [v6.5.0 changelog](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.5.0.md)

## Recent History
- [v6.4.1](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.4.1.md)
- [v6.4.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.4.0.md)
- [v6.3.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.3.0.md)
- [v6.2.5](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.2.5.md)
- [v6.2.4](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.2.4.md)
- [v6.2.3](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.2.3.md)
- [v6.2.1](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.2.1.md)
- [v6.2.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.2.0.md)
- [v6.1.3](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.1.3.md)
- [v6.1.2](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.1.2.md)
- [v6.1.1](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.1.1.md)
- [v6.1.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.1.0.md)
- [v6.0.0](https://github.com/RGXMods/BLU/blob/main/docs/changelogs/6.0.0.md)
