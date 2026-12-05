# Agent instructions

Newly authored for this package. This file is the shared guide for coding agents.

- Read [README.md](README.md), [GAME_DESIGN.md](GAME_DESIGN.md) and [ARCHITECTURE.md](ARCHITECTURE.md) before gameplay changes.
- `src/oxymoronatron.bas` is the working reconstruction. If the original listing surfaces, preserve its exact bytes separately and record its provenance.
- Target the Atari 2600 and a 4 KB ROM. Track kernel choice, RAM usage, sprite and missile ownership, and ROM size when editing the working source.
- Give state variables descriptive aliases when supported. Document the purpose and lifetime of any shared storage. Keep gameplay and frame timing changes small enough to test independently.
- Record the exact compiler invocation and toolchain versions, byte size of any built ROM, and Stella checks actually run. Mark skipped checks as pending and give the reason.
- Update the design, architecture, roadmap or changelog when a change affects its contents. See [CONTRIBUTING.md](CONTRIBUTING.md) for the smoke test.
