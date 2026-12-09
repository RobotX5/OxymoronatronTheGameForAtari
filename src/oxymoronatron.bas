 rem Oxymoronatron: The Game
 rem Newly written reconstruction from the original prototype description.
 set romsize 4k
 set smartbranching on

 dim lifeCount = a
 dim shotActive = b
 dim fireHeld = c
 dim enemyDelay = d
 dim enemyInterval = e
 dim enemyStep = f
 dim soundFrames = g
 dim safeFrames = h
 dim waveHits = i
 dim musicStep = j
 dim musicTicks = k
 dim musicMode = l

 dim stage = m

 dim bestHigh = n
 dim bestMid = o
 dim bestLow = p
 rem Game-over display reuses idle movement and shot variables.
 dim finalHigh = b
 dim finalMid = d
 dim finalLow = e
 dim cardFrames = f
 bestHigh = 0
 bestMid = 0
 bestLow = 0
 dim relay = q
 dim controls = t
 dim pilot = r
 dim effect = s
titleScreen
 relay = 0
 score = 0
 scorecolor = $0e
 COLUBK = $00
 COLUPF = $ae
 player0y = 205
 player1y = 205
 missile0y = 205
 playfield:
 .....XXX.X.X.X.X.X...X.XXX......
 .....X.X.X.X.X.X.XX.XX.X.X......
 .....X.X..X...X..X.X.X.X.X......
 .....X.X.X.X..X..X...X.X.X......
 .....XXX.X.X..X..X...X.XXX......
 ................................
 XX..XXX.X.X..X..XXX.XX..XXX.X.X.
 X.X.X.X.XXX.X.X..X..X.X.X.X.XXX.
 XX..X.X.XXX.XXX..X..XX..X.X.XXX.
 X.X.X.X.XXX.X.X..X..X.X.X.X.XXX.
 X.X.XXX.X.X.X.X..X..X.X.XXX.X.X.
end
titleWait
 drawscreen
 if !joy0fire then goto titleWait
 if joy0right then relay = 1
newGame
 pilot = 1
 effect = 0
 stage = 1
 score = 0
 lifeCount = 3
 shotActive = 0
 fireHeld = 1
 enemyInterval = 4
 enemyStep = 0
 waveHits = 0
 safeFrames = 0
 soundFrames = 0
 AUDV0 = 0
 AUDV1 = 0
 musicMode = 1
 musicStep = 0
 musicTicks = 0
 AUDC1 = 12
 COLUBK = $02
 COLUPF = $84
 scorecolor = $0e
 gosub pilotSprite
 player1:
 %00100100
 %01111110
 %10111101
 %11111111
 %01111110
 %00111100
 %01100110
 %11000011
end
 pfclear
 pfpixel 29 0 on
 pfpixel 2 10 on
 pfpixel 4 10 on
 pfpixel 6 10 on
 player0x = 76
 player0y = 77
 missile0height = 3
 NUSIZ0 = $10
 gosub spawnEnemy

playFrame
 if switchreset then goto resetScores
 gosub readPilot
 if !controls{2} && player0x > 16 then player0x = player0x - 1
 if !controls{3} && player0x < 136 then player0x = player0x + 1
 if !controls{0} && player0y > 33 then player0y = player0y - 1
 if !controls{1} && player0y < 77 then player0y = player0y + 1

 if shotActive = 0 then goto readFire
 if missile0y < 6 then shotActive = 0 : goto readFire
 missile0y = missile0y - 3
readFire
 if controls{4} then fireHeld = 0 : goto moveEnemy
 if stage = 1 && fireHeld = 1 then goto moveEnemy
 fireHeld = 1
 if shotActive = 1 then goto moveEnemy
 shotActive = 1
 missile0x = player0x + 3
 missile0y = player0y - 8
 AUDC0 = 4
 AUDF0 = 7
 AUDV0 = 5
 effect = 1
 soundFrames = 6

moveEnemy
 enemyDelay = enemyDelay - 1
 if enemyDelay > 0 then goto render
 enemyDelay = enemyInterval
 player1y = player1y + 1
 enemyStep = enemyStep + 1
 if stage = 2 then goto skaterMove
 if stage = 3 then goto ramMove
 if enemyStep{0} then goto enemyBounds
 if player1x < player0x then player1x = player1x + 1 : goto enemyBounds
 if player1x > player0x then player1x = player1x - 1
 goto enemyBounds
skaterMove
 if enemyStep{3} then goto skateLeft
 if player1x < 136 then player1x = player1x + 2
 goto enemyBounds
skateLeft
 if player1x > 16 then player1x = player1x - 2
 goto enemyBounds
ramMove
 if enemyStep{3} then player1y = player1y + 1 : goto enemyBounds
 if player1x < player0x then player1x = player1x + 1 : goto enemyBounds
 if player1x > player0x then player1x = player1x - 1
enemyBounds
 if player1y > 82 then gosub spawnEnemy

render
 if shotActive = 0 then missile0y = 205
 COLUP0 = $ae
 if pilot = 2 then COLUP0 = $5c
 if safeFrames{2} then COLUP0 = $a2
 COLUP1 = $46
 if stage = 2 then COLUP1 = $ce
 if stage = 3 then COLUP1 = $2c
 gosub tickEffect
 if soundFrames = 0 then AUDV0 = 0
 gosub tickThirtyLives
 drawscreen

 if shotActive = 0 then goto checkPlayer
 if collision(missile0,player1) then goto hitEnemy
checkPlayer
 if safeFrames > 0 then safeFrames = safeFrames - 1 : goto playFrame
 if collision(player0,player1) then goto loseLife
 goto playFrame

hitEnemy
 score = score + 100
 asm
 lda score
 cmp bestHigh
 bcc .keepRecord
 bne .storeRecord
 lda score+1
 cmp bestMid
 bcc .keepRecord
 bne .storeRecord
 lda score+2
 cmp bestLow
 bcc .keepRecord
.storeRecord
 lda score
 sta bestHigh
 lda score+1
 sta bestMid
 lda score+2
 sta bestLow
.keepRecord
end
 shotActive = 0
 AUDC0 = 8
 AUDF0 = 12
 AUDV0 = 8
 effect = 2
 soundFrames = 12
 waveHits = waveHits + 1
 if waveHits < 4 then goto nextEnemy
 waveHits = 0
 if stage = 3 then goto nextEnemy
 stage = stage + 1
 enemyInterval = enemyInterval - 1
 NUSIZ0 = $20
 if stage = 3 then goto enterRam
 pfpixel 27 0 on
 COLUBK = $80
 player1:
 %10000001
 %11000011
 %01111110
 %10100101
 %11111111
 %00111100
 %01100110
 %11000011
end
 goto nextEnemy
enterRam
 pfpixel 25 0 on
 COLUBK = $30
 player1:
 %00111100
 %01111110
 %11111111
 %11000011
 %11111111
 %01011010
 %01011010
 %01000010
end
nextEnemy
 gosub spawnEnemy
 goto playFrame

loseLife
 lifeCount = lifeCount - 1
 AUDC0 = 7
 AUDF0 = 23
 AUDV0 = 10
 effect = 0
 soundFrames = 30
 shotActive = 0
 if lifeCount = 2 then pfpixel 6 10 off
 if lifeCount = 1 then pfpixel 4 10 off
 if lifeCount = 0 then goto gameOver
 safeFrames = 60
 player0x = 76
 player0y = 77
 gosub spawnEnemy
 if relay = 0 then goto playFrame
 pilot = 3 - pilot
 player1y = 205
 missile0y = 205
 player0y = 48
 COLUP0 = $ae
 if pilot = 2 then goto secondPilot
 player0:
 %11100111
 %10000010
 %11000010
 %10100110
 %11000010
end
 goto releasePad
secondPilot
 COLUP0 = $5c
 player0:
 %11100111
 %10000100
 %11000111
 %10100001
 %11000111
end
releasePad
 gosub handoffFrame
 gosub readPilot
 if switchreset then goto resetScores
 if !controls{4} then goto releasePad
acceptPad
 gosub handoffFrame
 gosub readPilot
 if switchreset then goto resetScores
 if controls{4} then goto acceptPad
 gosub pilotSprite
 fireHeld = 1
 player0y = 77
 gosub spawnEnemy
 goto playFrame

readPilot
 rem Normalize the active port to active-low bits U D L R Fire.
 asm
 lda SWCHA
 ldx pilot
 cpx #2
 beq .rightPort
 lsr
 lsr
 lsr
 lsr
 bit INPT4
 jmp .buttonState
.rightPort
 and #$0f
 bit INPT5
.buttonState
 bmi .releasedButton
 sta controls
 rts
.releasedButton
 ora #$10
 sta controls
end
 return

handoffFrame
 gosub tickEffect
 gosub tickThirtyLives
 drawscreen
 return

pilotSprite
 player0:
 %00111100
 %01111110
 %01011010
 %01111110
 %00111100
 %01111110
 %01000010
 %01100110
end
 return

tickEffect
 if soundFrames = 0 then AUDV0 = 0 : return
 soundFrames = soundFrames - 1
 if effect = 1 then AUDF0 = 20 - soundFrames - soundFrames
 if effect = 2 then AUDF0 = 29 - soundFrames - soundFrames
 if effect = 2 then AUDV0 = soundFrames
 if soundFrames = 0 then AUDV0 = 0
 return

resetScores
 bestHigh = 0
 bestMid = 0
 bestLow = 0
 AUDV0 = 0
 AUDV1 = 0
 goto titleScreen

gameOver
 asm
 lda score
 sta finalHigh
 lda score+1
 sta finalMid
 lda score+2
 sta finalLow
end
 cardFrames = 0
 musicMode = 2
 musicStep = 32
 musicTicks = 0
 missile0y = 205
 player1y = 205
 player0y = 205
 COLUBK = $42
 COLUPF = $0e
 gosub showFinal
waitForRelease
 gosub drawGameOver
 gosub readPilot
 if switchreset then goto resetScores
 if !controls{4} then goto waitForRelease
waitForFire
 gosub drawGameOver
 gosub readPilot
 if switchreset then goto resetScores
 if !controls{4} then goto newGame
 goto waitForFire

showFinal
 playfield:
 ..........XXX.XX..X.X...........
 ...........X..X.X.X.X...........
 ...........X..XX...X............
 ...........X..X.X..X............
 ...........X..X.X..X............
 ................................
 .......X..XXX..X..XXX.X.X.......
 ......X.X.X...X.X..X..XXX.......
 ......XXX.X.X.XXX..X..XXX.......
 ......X.X.X.X.X.X..X..XXX.......
 ......X.X.XXX.X.X.XXX.X.X.......
end
 asm
 lda finalHigh
 sta score
 lda finalMid
 sta score+1
 lda finalLow
 sta score+2
end
 return

showBest
 playfield:
 ................................
 ................................
 ................................
 ........XX..XXX.XXX.XXX.........
 ........X.X.X...X....X..........
 ........XX..XX..XXX..X..........
 ........X.X.X.....X..X..........
 ........XX..XXX.XXX..X..........
 ................................
 ................................
 ................................
end
 asm
 lda bestHigh
 sta score
 lda bestMid
 sta score+1
 lda bestLow
 sta score+2
end
 return

drawGameOver
 cardFrames = cardFrames + 1
 if cardFrames = 128 then gosub showBest
 if cardFrames = 0 then gosub showFinal
 if soundFrames > 0 then soundFrames = soundFrames - 1
 if soundFrames = 0 then AUDV0 = 0
 gosub tickThirtyLives
 drawscreen
 return

spawnEnemy
 player1x = rand & 63
 player1x = player1x + player1x
 player1x = player1x + 16
 player1y = 11
 enemyDelay = enemyInterval
 return

 rem 30 Lives (Oxymoronatron): guitar riff adapted from the supplied recording.
 rem The original G-minor riff is transposed up a whole step.
 rem Channel 1 is reserved for music; existing effects stay on channel 0.
 rem NTSC: 10 frames per 16th note is approximately 90 BPM.
tickThirtyLives
 if musicMode = 0 then return
 if musicTicks > 0 then goto musicHold
 if musicMode = 2 then goto checkStingEnd
 if musicStep = 32 then goto stopThirtyLives
 goto readMusicNote
checkStingEnd
 if musicStep = 40 then goto stopThirtyLives
readMusicNote
 AUDF1 = thirtyLivesNotes[musicStep]
 AUDV1 = 5
 if thirtyLivesNotes[musicStep] = 0 then AUDV1 = 0
 musicStep = musicStep + 1
 musicTicks = 10
musicHold
 musicTicks = musicTicks - 1
 return
stopThirtyLives
 AUDV1 = 0
 musicMode = 0
 return

 data thirtyLivesNotes
 11,0,11,0,8,8,9,9
 11,0,11,0,8,8,9,9
 11,0,11,0,8,8,9,9
 11,0,0,0,7,7,7,7
 8,0,9,9,11,0,11,0
end
