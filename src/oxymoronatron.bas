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
 dim armor = u
 dim cueEnd = v
 dim savedSpriteLo = w
 dim savedSpriteHi = x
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
 if stage = 4 then goto mothMove
 if stage = 5 then goto drillMove
 if stage = 6 then goto crabMove
 if stage = 7 then goto phantomMove
 if stage = 8 then goto crownMove
 if armor = 0 then goto drillMove
 if armor = 1 then goto crabMove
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
 goto enemyBounds
mothMove
 if enemyStep{2} then goto glideRight
glideLeft
 if player1x > 18 then player1x = player1x - 3
 goto enemyBounds
glideRight
 if player1x < 134 then player1x = player1x + 3
 goto enemyBounds
drillMove
 if !enemyStep{3} then goto ramMove
 player1y = player1y + 2
 goto enemyBounds
crabMove
 if enemyStep{4} then goto glideLeft
 goto glideRight
phantomMove
 if enemyStep{3} then goto ramMove
 if !enemyStep{0} then player1x = 152 - player1x
 goto enemyBounds
crownMove
 if armor = 0 then goto drillMove
 if armor = 1 then goto crabMove
 if enemyStep{4} then goto ramMove
 player1y = player1y - 1
 if player1x < player0x then goto glideRight
 goto glideLeft
enemyBounds
 if player1y > 82 then gosub spawnEnemy

render
 if shotActive = 0 then missile0y = 205
 COLUP0 = $ae
 if pilot = 2 then COLUP0 = $5c
 if safeFrames{2} then COLUP0 = $a2
 COLUP1 = robotColors[stage]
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
 if armor = 0 then goto destroyRobot
 armor = armor - 1
 if armor = 0 then goto exposedCore
 player1:
 %01000010
 %11100111
 %11101111
 %10011001
 %11110111
 %01101110
 %11011011
 %11110111
 %10100101
 %10100101
 %11000111
 %01000010
end
 goto armorSound
exposedCore
 player1:
 %00011000
 %00111100
 %01100110
 %11011011
 %10111101
 %10111101
 %11011011
 %01100110
 %00111100
 %00011000
end
armorSound
 shotActive = 0
 effect = 3
 AUDC0 = 6
 AUDF0 = 3
 AUDV0 = 11
 soundFrames = 16
 goto playFrame
destroyRobot
 if stage = 8 then gosub crownVictory
 goto blastRobot
awardRobot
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
 if stage = 8 then goto nextEnemy
 stage = stage + 1
 if enemyInterval > 2 then enemyInterval = enemyInterval - 1
 rem Each new wave has its own sixteen-note arrival phrase.
 musicMode = 3
 musicStep = stage - 2
 musicStep = musicStep * 16
 cueEnd = musicStep + 16
 musicTicks = 0
 NUSIZ0 = $20
 if stage = 3 then goto enterRam
 if stage = 4 then goto enterMoth
 if stage = 5 then goto enterDrill
 if stage = 6 then goto enterCrab
 if stage = 7 then goto enterPhantom
 if stage = 8 then goto enterCrown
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
 goto nextEnemy
enterMoth
 pfpixel 23 0 on
 COLUBK = $50
 player1:
 %10000001
 %11000011
 %11100111
 %11111111
 %01011010
 %10111101
 %01100110
 %00100100
end
 goto nextEnemy
enterDrill
 pfpixel 21 0 on
 COLUBK = $b0
 player1:
 %00011000
 %00111100
 %00011000
 %00111100
 %01111110
 %11011011
 %11111111
 %01100110
end
 goto nextEnemy
enterCrab
 pfpixel 19 0 on
 COLUBK = $20
 player1:
 %10100101
 %10000001
 %11111111
 %01111110
 %11011011
 %01111110
 %10100101
 %11000011
end
 goto nextEnemy
enterPhantom
 pfpixel 17 0 on
 COLUBK = $90
 player1:
 %01010101
 %10101010
 %11111111
 %11011011
 %01111110
 %00111100
 %01100110
 %00100100
end
 goto nextEnemy
enterCrown
 pfpixel 15 0 on
 COLUBK = $40
 goto nextEnemy
crownSprite
 player1:
 %01000010
 %11100111
 %11111111
 %10011001
 %11111111
 %01111110
 %11011011
 %11111111
 %10100101
 %10100101
 %11100111
 %01000010
end
 return
nextEnemy
 gosub spawnEnemy
 goto playFrame

 rem Show the blast on the enemy sprite, then restore its stage artwork.
blastRobot
 rem Keep sprite data out of the stack during drawscreen.
 asm
 lda player1pointer
 sta savedSpriteLo
 lda player1pointer+1
 sta savedSpriteHi
end
 missile0y = 205
 AUDC0 = 8
 AUDV0 = 10
 AUDF0 = 4
 COLUP1 = $0e
 player1:
 %00000000
 %00011000
 %00111100
 %01111110
 %01111110
 %00111100
 %00011000
 %00000000
end
 gosub blastFrames
 COLUP1 = $2e
 AUDF0 = 9
 player1:
 %10000001
 %01011010
 %00111100
 %11100111
 %11100111
 %00111100
 %01011010
 %10000001
end
 gosub blastFrames
 COLUP1 = $46
 AUDF0 = 18
 AUDV0 = 5
 player1:
 %01000010
 %00010000
 %10000001
 %00000100
 %00100000
 %10000001
 %00001000
 %01000010
end
 gosub blastFrames
 asm
 lda savedSpriteHi
 sta player1pointer+1
 lda savedSpriteLo
 sta player1pointer
end
 rem The normal enemies and blast frames are eight pixels tall.
 rem spawnEnemy selects the full Crown sprite again after a boss kill.
 goto awardRobot
blastFrames
 gosub tickThirtyLives
 drawscreen
 gosub tickThirtyLives
 drawscreen
 return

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
 if effect = 3 then AUDF0 = armorRingPitch[soundFrames]
 if effect = 3 then AUDV0 = armorRingVolume[soundFrames]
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
 armor = 0
 if stage = 8 then armor = 2 : gosub crownSprite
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
 if musicMode = 4 then goto victoryNote
 if musicMode = 3 then goto waveCue
 if musicMode = 2 then goto checkStingEnd
 if musicStep = 32 then goto stopThirtyLives
 goto readMusicNote
crownVictory
 musicMode = 4
 musicStep = 0
 musicTicks = 0
 return
victoryNote
 if musicStep = 80 then goto stopThirtyLives
 AUDC1 = 12
 AUDF1 = victoryNotes[musicStep]
 AUDV1 = 5
 if victoryNotes[musicStep] = 0 then AUDV1 = 0
 musicStep = musicStep + 1
 musicTicks = 4
 goto musicHold
waveCue
 if musicStep = cueEnd then goto stopThirtyLives
 AUDC1 = 12
 AUDF1 = waveNotes[musicStep]
 AUDV1 = 6
 if waveNotes[musicStep] = 0 then AUDV1 = 0
 musicStep = musicStep + 1
 musicTicks = 5
 goto musicHold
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

 data robotColors
 $00,$46,$ce,$2c,$5e,$ae,$3c,$8e,$1e
end
 data waveNotes
 16,12,9,6,0,6,0,9,12,9,6,4,0,4,6,0
 21,21,0,16,16,0,12,0,21,16,12,9,0,12,16,0
 7,11,7,14,7,11,7,0,6,9,6,12,6,9,6,0
 28,24,20,16,12,8,4,0,28,24,20,16,12,8,4,0
 13,0,13,10,0,10,8,0,15,0,15,12,0,12,9,0
 5,0,19,0,6,0,18,0,7,0,17,0,8,0,16,0
 30,0,30,22,0,22,16,0,30,22,16,11,8,6,4,0
end

 data victoryNotes
 16,12,9,6,4,0,6,0,16,12,9,6,4,0,3,0
 14,10,7,5,3,0,5,0,14,10,7,5,3,0,2,0
 16,0,12,9,0,6,4,0,12,0,9,6,0,4,3,0
 9,7,6,4,3,4,6,7,9,0,6,0,4,4,4,0
 16,12,9,0,6,4,3,0,4,0,6,0,9,9,9,0
end

 rem Read backwards as the impact decays into a metallic rattle.
 data armorRingPitch
 28,20,27,17,25,14,22,11,19,9,16,7,12,5,8,3
end
 data armorRingVolume
 0,1,1,2,1,3,2,4,3,5,4,6,6,8,9,12
end
