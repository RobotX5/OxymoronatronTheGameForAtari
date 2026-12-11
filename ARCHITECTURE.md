# Architecture

Newly authored for the reconstructed prototype.

The game uses the standard batari Basic kernel with a 4 KB ROM. Player 0 is the player robot, player 1 is the enemy robot, and missile 0 is the shot. Three playfield dots show remaining lives. The kernel's score display shows the current or final score.

`newGame` resets the score, life count, player position, active shot, progress counters and sound. `playFrame` processes inputs, advances the enemy, updates sound and displays the frame. Collision checks run immediately after `drawscreen` so they use the rendered frame's TIA collision flags. A projectile hit takes priority over player contact if both occur in one frame.

The program allocates twenty-four byte variables (a–x), including three for music and one for the current stage. The kernel supplies object coordinates and collision flags. `enemyInterval` is the frame delay between movements and `waveHits` counts kills toward the next level. `fireHeld` detects a fresh button press, `safeFrames` limits repeated damage, and `soundFrames` controls the duration on audio channel 0. Game over hides both robots and the missile, preserves the score and waits for fire or console Reset.

The assembled ROM occupies 4,096 bytes. The build reported one byte of remaining ROM space before padding.

Three bytes (n–p) hold the six packed-decimal record digits. Game over reuses idle gameplay variables for the final score and the display timer.

Relay mode, active pilot and sound-effect type use q, r and s. Channel 0 sweeps the laser pitch and fades explosion noise. Channel 1 plays the music.

The active pilot selects the joystick port. Byte t holds the sampled directions and Fire button during gameplay and turn changes.

Byte u holds enemy armor and v marks the end of the current wave melody. The six-frame explosion keeps the enemy artwork pointer in bytes w–x while drawing. This keeps saved sprite data and return addresses clear of the display kernel’s stack scratch space.
