# Contributing

Newly authored for this package.

Read [AGENTS.md](AGENTS.md) for hardware constraints and source provenance. Keep each working change focused on a single behavior or build fix. Include the build command, tool versions, resulting ROM size and observations with the change.

## Stella smoke test

1. Boot the ROM and check that the playfield and sprites display steadily.
2. Move in all supported directions and check that the player stays in bounds.
3. Fire at an enemy. Verify projectile behavior, score progression and shot and hit sounds.
4. Let an enemy contact the player. Confirm that lives decrease once for the collision and game over occurs after the third loss.
5. Survive long enough to confirm that enemy aggression rises as designed.
6. Restart. Verify the starting score, three lives, initial difficulty and cleared transient state. Repeat to catch state carried over from the previous game.

For any unchecked behavior, record the reason. If a build fails, record the first compiler or assembler diagnostic and the command that produced it.
