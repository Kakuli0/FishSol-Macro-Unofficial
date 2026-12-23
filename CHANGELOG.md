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
- 1366x768: advanced fishing detection now measures the bar width on the row where
  the bar was found, instead of always on row 531. If the bar was a few pixels lower,
  it used to click on every pass.
- `SendWebhook` now has connection timeouts, so a bad connection can no longer hang
  the macro (for example when closing it).
- The Test Webhook button now shows whether Discord accepted the test message.
  `SendWebhook` returns the HTTP status for this.
- Biomes tab: the Radiant Forest and Lost Forest checkboxes are now saved and loaded.
  Their keys had a space (`BiomeRadiant Forest`), so they did not match the controls
  (`BiomeRadiantForest`) nor the key the Biomes plugin reads. Unchecking them did not
  stop the Discord notification, and they always showed as checked after a restart.
- Biomes plugin: Radiant Forest and Lost Forest notifications now use their own embed
  color (blue violet and forest green) instead of the default white.
- Biome detection (`CheckBiome`) now reports the current biome on every check, not
  only when the biome changes. Before, the second check in the same biome returned
  "None", so the Biome Selector, Biome Randomizer and Strange Controller were used
  again even when the selected biome was already active. `biome` is also cleared
  at the start, so an old value is not reused when the log has no biome line.
- Starting the macro (F1) now saves the resolution to the right `settings.ini` key.
  A missing quote made it write to an unused `"resolution` key. No visible change,
  because the resolution dropdown already saved it correctly.
- VIP pathing: the forced respawn action now walks back to the fishing spot with the
  same path as Auto-Sell. The old path was shorter, and in an overnight 1080p test
  both forced respawns ended in a pathing failsafe.
- After a pathing failsafe, the fishing loops now go straight to the pathing. They used
  to play the minigame without a bar first, which wasted about 11 seconds, could
  click blindly and counted an extra cycle.
- Biome detection (`CheckBiome`) now reads the last 64 KB of the Roblox log instead of
  10 KB. Biome lines can be up to 28 KB apart, so it sometimes returned "None".
- The fishing loops now respect the Forced Respawn Check toggle. They checked for the
  "Potion Crafted" text on every cycle even when the toggle was off, so the macro
  could still respawn and walk to the shop. Turning it off also cancels a pending
  respawn.
- VIP pathing: the forced respawn action now walks to the shop with the same key times
  as Auto-Sell. It stepped back less before the jump and walked less after it, and
  the character could get stuck against the wall.
- Biome detection (macro and Biomes plugin) now only reads the Roblox Player logs.
  Roblox Studio writes its logs in the same folder, so with Studio open the biome
  could be missed.
- The Start, Pause and Stop buttons (and closing the window) now run the same code as
  F1, F2 and F3. The buttons used older copies: Start did not turn on the Forced
  Respawn Check timer, Pause did not turn it off, and Stop did not release the keys.
  The unused `StartScript(res)` function was removed.
- The macro now opens normally when the donator list cannot be downloaded. The download
  has time limits, and the Credits tab shows a short message instead of an error.
- Stopping the macro (F3, Stop or closing the window) now also releases Z and Q, the
  movement keys used by AZERTY Pathing. Only W, A, S and D were released.
- Interface and webhook texts: fixed spelling and grammar ("Aswell", "recieve", the
  Auto Craft description), made the Select Biome help clearer, and corrected the Biome
  Selector interval (61 minutes, not 60).

### Removed
- Unused image loader (`imageLoad`, `IMAGE_LOADER`) and two empty Discord/Robux
  picture controls on the Main tab. No visible change.
- Empty Minigame and Summer pathing comment headers.
- Unused leftovers from the Easter pathing and the Auto Rejoin failsafe: the Pause
  Auto Roll and Limited Pathing settings, the `PressE`/`UnPressE` labels, and the
  Auto Rejoin private server link (`UpdatePrivateServer`, `code`). The Biomes
  private server link is kept. Old `pauseAutoRoll`, `limitedPathing` and
  `privateServerLink` keys in the `[Macro]` section of `settings.ini` are simply
  ignored.
- Comments above the Forced Respawn check functions said "Auto Crafter"; they now
  say "Forced Respawn Check".
- Unused `globalFailsafeTimer` (left over from the Auto Rejoin failsafe; it was set
  in the fishing loops but never checked) and a duplicated read of the
  `azertyPathing` setting at startup. No visible change.

### Added
- Roblox status alerts: with the failsafe webhook on, the macro sends a Discord message
  when Roblox closes, when it disconnects (with the reason from the Roblox log) and
  after 3 pathing failsafes in a row. Without internet the alerts wait and are sent
  when the connection is back. It does not reconnect.
- If Roblox closes, the macro now pauses itself within about 5 seconds, even in the
  middle of a path. It used to keep clicking and pressing keys on the desktop. F1
  resumes it.
- `.gitignore` entries for `settings.ini` (keeps the webhook private),
  `debug_log.txt` and the local `FishSol-v2.3/` reference folder.

## legacy-eggsol branch (based on EggSol v1.9.6-2)

### Fixed
- Abyssal Easter pathing: Pause Auto Roll now works.
- Auto Roll button click coordinates (1080p and 1366x768 measured, 1440p estimated).
- Global failsafe timer is reset after an auto rejoin and after the fishing bar is
  detected, so the rejoin failsafe no longer triggers again right after rejoining.
