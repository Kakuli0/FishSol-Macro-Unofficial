> ## ⚠️ UNOFFICIAL FORK - NOT THE ORIGINAL PROJECT
> This repository is an **independent, unofficial, non-commercial fork** of **fishSol Macro** by **ivelchampion249**.
> It is **not** the official project, it is **not** endorsed by or affiliated with the original developers, and it is **not** affiliated with Roblox or the developers of Sol's RNG.
>
> - **Original download (official releases):** https://github.com/ivelchampion249/FishSol-Macro/releases/latest
> - **Original repository:** https://github.com/ivelchampion249/FishSol-Macro
> - **Original Discord server (official support):** https://discord.gg/CvZdRea9YH
>
> If you just want to use the macro as the original authors intended, please **download it from the original links above**.

<div align="center" style="text-align: center;">
<h1><img src="icon.ico" height="30px">&nbsp;&nbsp;fishSol Macro - Unofficial Fork</h1>
<p>A macro for the Roblox game Sol's RNG, specifically to automate its fishing minigame.<br>This fork exists to fix and improve the original.</p>

<!-- Badges below point to the ORIGINAL project, not to this fork -->
![GitHub Downloads (original project)](https://img.shields.io/github/downloads/ivelchampion249/fishSol-Macro/total)
![GitHub Release (original project)](https://img.shields.io/github/v/release/ivelchampion249/FishSol-Macro)
![Static Badge](https://img.shields.io/badge/license-CC_BY--NC--ND_4.0-orange)
![Static Badge](https://img.shields.io/badge/status-unofficial_fork-red)

</div>

## About this fork
This is a public fork maintained in my free time as a **learning project**. The goal is to understand, in depth, how a macro like this works: AutoHotkey v1.1, pixel and image search, timing, resolution and DPI handling, GUIs and failsafes.

All the credit for the idea, the design and the original code goes to the original authors (see [Credits](#credits)). This fork only builds on top of their work.

## Permission from the original author
The original creator, **ivelchampion249**, gave me permission to publish this fork with modifications, under these conditions:

- Give him **full credit**, with a link to the **original download** and the **original Discord server** (both at the top of this file).
- Keep the project clearly **unofficial** and **non-commercial**.
- Leave the **license unchanged**.

This fork follows all of them. If the original author asks for any change or for this repository to be taken down, I will do it.

## Credits
- **ivelchampion249** - original creator of fishSol Macro ([YouTube](https://www.youtube.com/@ivelchampion) - [original repository](https://github.com/ivelchampion249/FishSol-Macro))
- **maxstellar** - lead developer of the original project ([Twitch](https://www.twitch.tv/maxstellar))
- **cresqnt** - frontend developer of the original project ([website](https://cresqnt.com))
- **NadirRift** - general programmer of the original project ([Twitch](https://www.twitch.tv/nadirrift))
- Everyone listed in the in-app **Credits** tab and in the original `DONATORS.txt`.

The original credits inside the macro (the **Credits** tab and the donators list) are kept as they are.

## License
The original project is licensed under **[Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](LICENSE.md)**. The license file is kept **unchanged** in this fork.

- This fork is **non-commercial**: it will never be sold, monetized or presented as the official project.
- Modifications are published here **only** with the explicit permission of the original author (see above). That permission does not extend to anyone else: if you want to reuse or redistribute modified versions, ask the original author first.

## What will be done in this fork

**Current base:** official release **v2.3** (synced on 2026-12-13). The `main` branch of the original repository is older (EggSol v1.9.6-2), because new versions are only published as `.zip` files in its Releases, so this fork is synced from those releases.

Work is done step by step, and every difference from the original is written in [`CHANGELOG.md`](CHANGELOG.md).

1. **Fix current errors.** Review the open issues and verify each one against the real code before fixing it.
2. **Small design improvements.** Better GUI layout, consistency and readability, keeping the current look and structure.
3. **Follow the issues.** Watch the issues of the original repository and of this fork, and implement the ones that are worth it.
4. **New features that fit the project.** Only small, well-tested additions, with their risks explained.

Rules I follow for this fork:
- AutoHotkey **v1.1** syntax only (not v2).
- Only input simulation, screen/pixel reading and image search. **No** code that injects into Roblox, uses executors/exploits or bypasses anti-cheat.
- Reuse the existing code, naming and structure; small and targeted changes.

## Installation
1. Download [AutoHotKey v1.1](https://www.autohotkey.com/) (not v2.0) and install it.
2. Get the files:
   - **Original macro (recommended):** download the [latest official release](https://github.com/ivelchampion249/FishSol-Macro/releases/latest) and extract the .zip file into an empty folder.
   - **This fork:** use **Code > Download ZIP** on this repository (or clone it) and extract it into an empty folder. The fork is work in progress and may be less stable than the original.
3. Run fishSol through the .ahk file by double-clicking it, or right-clicking it and selecting "Run script".

Requirements: 100% Windows scaling and Roblox in fullscreen mode. Supported resolutions: 1920x1080, 2560x1440 and 1366x768.

## Plugins
Download your desired plugin from the [original release](https://github.com/ivelchampion249/FishSol-Macro/releases/latest) or from the `plugins` folder of this repository, and drag it into the `plugins` folder. A tab for the plugin should automatically show up when you restart the macro.

## Tutorials (original)
Watch this YouTube tutorial to set up the macro! https://youtu.be/6aSNqj3PBpU
<br>
Watch this YouTube tutorial about the new features: https://youtu.be/piHhcXpckSk

## Features (original)
- Auto-Fish
- Auto-Sell
- Different Resolution Settings
- Different Pathing Options
- QWERTY and AZERTY keyboard support
- Fishing & Pathing Failsafes
- Auto-Unequip
- More to come!

## Need help?
- **Problems with this fork:** open an [issue in this repository](https://github.com/Kakuli0/FishSol-Macro-Unofficial/issues). Please include your version, resolution and what you did.
- **Problems with the original macro:** join the [original Discord server](https://discord.gg/CvZdRea9YH).
- Please **do not ask the original authors for support** about changes made in this fork.

## Disclaimer
Using macros in Roblox games **can put your account at risk**, and the developers of the game discourage fishing macros. This software is provided "as is", without warranty of any kind. **You use it at your own risk**, and neither the original authors nor the maintainer of this fork are responsible for bans or any other consequences.

Happy fishing, gamblers!
