# Changelog

All notable differences between this unofficial fork and the original
[FishSol-Macro](https://github.com/ivelchampion249/FishSol-Macro) are listed here.

The fork is synced from the official releases (`.zip` files), because the `main`
branch of the original repository is not updated with each release.

## [Unreleased]

### Changed
- Synced with the official release **v2.3** (2026-12-13). The previous base was the
  original `main` branch (EggSol v1.9.6-2).
- Easter and Snowman pathing, their GUI images and the Easter plugin were removed,
  because they are not part of v2.3. The previous work is kept in the
  `legacy-eggsol` branch.
- README: documented the v2.3 base and removed the Auto-Rejoin Failsafe from the
  feature list (it does not exist in v2.3).

### Fixed
- Restored the `#Requires AutoHotkey v1.1` directive (it was commented out in v2.3),
  so running the macro with AutoHotkey v2 shows a clear version warning.
- 1366x768: the fishing loop (`DoMouseMove3`) now turns off its own timer when the
  fishing bar is detected, like the 1080p and 1440p loops. It used to turn off the
  1080p timer instead.

### Added
- `.gitignore` entries for `settings.ini` (keeps the webhook private),
  `debug_log.txt` and the local `FishSol-v2.3/` reference folder.

## legacy-eggsol branch (based on EggSol v1.9.6-2)

### Fixed
- Abyssal Easter pathing: Pause Auto Roll now works.
- Auto Roll button click coordinates (1080p and 1366x768 measured, 1440p estimated).
- Global failsafe timer is reset after an auto rejoin and after the fishing bar is
  detected, so the rejoin failsafe no longer triggers again right after rejoining.
