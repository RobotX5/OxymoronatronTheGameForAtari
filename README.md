# Oxymoronatron: The Game

This is the official Oxymoronatron Game for the Atari 2600. The game is a robot shooter. This prototype is a **new batari Basic reconstruction** based on the earlier game's feature list. The earlier attempted source remains unavailable. The documentation and configuration in this package were newly authored.

## Play

[Play Oxymoronatron in your browser](https://robotx5.github.io/OxymoronatronTheGameForAtari/play/). Press Space on the title screen to start. Move with the arrow keys and press Space to shoot. The player loads the same cartridge as the desktop emulator.

For two-player relay, hold Right while pressing Fire (Space in the browser) on the title screen. P1 uses the left joystick and P2 the right. Both pilots share three lives, one score and weapon progress. When your pilot number appears, press Fire on your own joystick. In the browser, P2 moves with T/F/G/H (up/left/down/right) and fires with A. Level two unlocks a wider cannon that repeats while Fire is held. Console Reset returns to mode selection.

To run the sample from a clone, start `python3 -m http.server 8000` in the repository root and open <http://localhost:8000/play/>. The emulator and ROM are included. To embed the published player on another site:

```html
<iframe src="https://robotx5.github.io/OxymoronatronTheGameForAtari/play/"
        title="Play Oxymoronatron for Atari 2600" allow="autoplay; fullscreen"
        style="width:100%;max-width:840px;height:700px;border:0"></iframe>
```

Open [rom/oxymoronatron.bin](rom/oxymoronatron.bin) in Stella. Use the joystick in port 1 to move and press fire to shoot. Destroy enemy robots for 100 points each. The blue marks at the bottom show your three lives. Four kills advance you from red Trackers to green Skaters, which weave across a blue arena. Four more unlock gold Rams, which alternate between tracking and diving. Every four kills opens another wave. Moths make short zigzags, Drills accelerate into dives, Crabs sweep sideways, and Phantoms jump between mirrored positions. At 2,800 points the Crown arrives. Break two layers of armor to expose its diving core, then land the third shot. Each new wave has its own arrival tune. Upper-right marks show your level. The red Try Again screen keeps your final score. Every two seconds, the game-over display switches between your final score and BEST, the highest score this session. Restarting with fire keeps the record. Console Reset or reloading the cartridge clears it. Press fire to start a fresh game, or use the console Reset switch at any time.

## Screenshots

![Oxymoronatron title screen in cyan pixel lettering.](docs/screenshots/title.png)

![Level 1. A red Tracker approaches the cyan player, with three lives and zero points.](docs/screenshots/gameplay.png)

![Level 2. A green Skater enters the blue arena at 400 points.](docs/screenshots/skater.png)

![Level 3. A gold Ram enters the rust-colored arena at 800 points.](docs/screenshots/ram.png)

![TRY AGAIN appears above the final score of 800.](docs/screenshots/game-over.png)

![BEST shows a session record of 800 points.](docs/screenshots/best.png)

## Build

The bundled NTSC ROM compiled to exactly 4,096 bytes with batari Basic 1.9 and DASM 2.20.15-SNAPSHOT. For the official WebAssembly distribution, place `wasmtime` on your PATH and set `bB` to the absolute path of the extracted batari Basic directory. On macOS or Linux, run these commands from the project root:

```sh
mkdir -p build
cp src/oxymoronatron.bas build/
cd build
sh "$bB/2600basic.sh" oxymoronatron.bas
wc -c oxymoronatron.bas.bin
```

The command should produce `build/oxymoronatron.bas.bin`. See [batari Basic releases](https://github.com/batari-Basic/batari-Basic/releases/tag/v1.9) for the toolchain and [CONTRIBUTING.md](CONTRIBUTING.md) for the gameplay test.

## Verification

Stella ran the 4 KB NTSC cartridge through the title, the original three levels, loss of all lives, and restart at zero points. Physical-console and audio listening checks are pending.

## Project files

- [Source](src/oxymoronatron.bas)
- [Game design](GAME_DESIGN.md)
- [Architecture](ARCHITECTURE.md)
- [Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Agent instructions](AGENTS.md)
