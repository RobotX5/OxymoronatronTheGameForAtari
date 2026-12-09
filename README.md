# Oxymoronatron: The Game

This is the official Oxymoronatron Game for the Atari 2600. The game is a robot shooter. This prototype is a **new batari Basic reconstruction** based on the earlier game's feature list. The earlier attempted source remains unavailable. The documentation and configuration in this package were newly authored.

## Play

[Play Oxymoronatron in your browser](https://robotx5.github.io/OxymoronatronTheGameForAtari/play/). Move with the arrow keys and press Space to shoot. The player loads the same cartridge as the desktop emulator.

To run the sample from a clone, start `python3 -m http.server 8000` in the repository root and open <http://localhost:8000/play/>. The emulator and ROM are included. To embed the published player on another site:

```html
<iframe src="https://robotx5.github.io/OxymoronatronTheGameForAtari/play/"
        title="Play Oxymoronatron for Atari 2600" allow="autoplay; fullscreen"
        style="width:100%;max-width:840px;height:700px;border:0"></iframe>
```

Open [rom/oxymoronatron.bin](rom/oxymoronatron.bin) in Stella. Use the joystick in port 1 to move and press fire to shoot. Destroy enemy robots for 100 points each. The blue marks at the bottom show your three lives. The arena turns red at game over. Press fire to start a fresh game, or use the console Reset switch at any time.

## Screenshots

![The cyan player fires upward at a red robot. Three blue life markers remain at the lower left.](docs/screenshots/gameplay.png)

![The arena turns red at game over. The robots and life markers disappear, leaving the final score of 000100.](docs/screenshots/game-over.png)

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

A clean rebuild matched the bundled ROM byte for byte. Stella 7.0 identified it as a 4 KB NTSC cartridge and started it in headless mode. Interactive gameplay and audio checks are still pending.

## Project files

- [Source](src/oxymoronatron.bas)
- [Game design](GAME_DESIGN.md)
- [Architecture](ARCHITECTURE.md)
- [Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Agent instructions](AGENTS.md)
