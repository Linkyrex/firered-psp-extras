# Pokémon FireRed on PSP: extras for the native homebrew port

Additions to [JustKidding23's PSP port of Pokémon FireRed](https://github.com/JustKidding23/Pokemon-FireRed-PSP):
a patch and a build script. This repository holds no game code, graphics, music
or ROM of the original: the build fetches the port and uses **your own** ROM.

![Title screen](images/title.png)

![Settings menu](images/menu.png)

## What the patch adds

Everything is in the settings menu (the music note button), saved in `settings.ini`.

**Picture and sound**
- xBRZ filter (besides raw and smooth), motion blend
- Scanlines or LCD grid, colour correction with saturation, contrast, brightness
- Volume
- How long ago the game was saved, at the bottom of the menu
- A fix meant to stop tearing at the bottom of the screen

**Text** (submenu)
- A page of text appears at once
- Hold A to turn pages by itself; the time grows with the number of words
- Level-up stat pages turn the same way

**Battles**
- Every message and page takes the same short time (0.5 s) while A is held
- Hold A to fight: FIGHT and the move the cursor is on (the last one used) are confirmed; animations play in full

**Autosave** (submenu, off by default)
- After a battle
- Due after 3 minutes: saves on entering or leaving a building, or opening the START menu
- Forced after 10 minutes: saves as soon as you can walk freely
- Keeps the last 10 autosaves and a copy of your last manual save, and restores them
- Starts working once the adventure has been saved by hand

Autosave writes your save file. Keep a copy of it.

## More PSP ports

- [Apotris PSP Edition](https://github.com/Linkyrex/apotrisPSP) (block-stacking puzzle game)
- [The Minish Cap for PSP](https://github.com/Linkyrex/minish-cap-psp)
- [Pokémon Mystery Dungeon: Red Rescue Team for PSP](https://github.com/Linkyrex/pmd-red-psp)

## Build

You need your own ROM of the US version and what the port's own
[README](https://github.com/JustKidding23/Pokemon-FireRed-PSP#readme) lists
(Linux or WSL; other systems can use a Linux container).

    ./build.sh path/to/your/firered.gba

Copy `work/out/PSP/GAME/FIRERED_PSP/` to `PSP/GAME/` on the memory stick.
The PSP needs custom firmware.

## Known problems

- Quitting with the CustomHOME plugin can freeze the PSP.
- Not yet checked on a PSP: the autosave after a battle and at building doors,
  the speed with xBRZ, the tearing fix.

## Credits and licence

- The port: [JustKidding23](https://github.com/JustKidding23/Pokemon-FireRed-PSP),
  built on [pret/pokefirered](https://github.com/pret/pokefirered)
- The xBRZ filter follows [xBRZ](https://sourceforge.net/projects/xbrz/) by Zenju

The additions are under the GPL-3.0 (see `LICENSE`). The licence does not cover
the port, the decompilation or anything of the game. Pokémon belongs to
Nintendo, Creatures and GAME FREAK; this project is not affiliated with them.
