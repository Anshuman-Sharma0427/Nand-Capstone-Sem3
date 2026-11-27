// K = 13
// Box starts at row K = 13
// Width = 16 * ((K mod 4) + 1) = 32 pixels (2 words)
// Height = 20 rows
// Starting screen address = SCREEN + (32 * K) = 16384 + 416 = 16800
// Any key pressed: draw black; no key pressed: erase with white.

// Continuously check the keyboard.
(LOOP)
@KBD
D=M
@BLACK
D;JGT

// No key is pressed: prepare white pixels (0).
@0
D=A
@R15
M=D
@DRAW
0;JMP

// A key is pressed: prepare black pixels (-1).
(BLACK)
@1
D=-A
@R15
M=D

// Draw or erase 20 rows, 32 pixels (two words) per row.
(DRAW)
@16800
D=A
@R13
M=D

@20
D=A
@R14
M=D

(ROW)
// Write the first 16-pixel word.
@R15
D=M
@R13
A=M
M=D

// Move to the second word in this row and write it.
@R13
M=M+1
@R15
D=M
@R13
A=M
M=D

// Move from the second word to the first word of the next row.
// Each screen row has 32 words, so advance another 30 words.

@31
D=A
@R13
M=D+M

// Decrease the row counter.
@R14
MD=M-1
@ROW
D;JGT

// Repeat so key presses and releases update the box.
@LOOP
0;JMP
