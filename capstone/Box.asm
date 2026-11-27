// K = 29
// Box width = 32 pixels
// Box height = 20 pixels
// Starting screen address = 16384 + (29 * 32) = 17312

(LOOP)
    @KBD
    D=M
    @CLEAR
    D;JEQ

    @color
    M=-1
    @DRAW
    0;JMP

(CLEAR)
    @color
    M=0

(DRAW)
    @17312
    D=A
    @address
    M=D

    @20
    D=A
    @rows
    M=D

(ROW_LOOP)
    @color
    D=M

    @address
    A=M
    M=D
    A=A+1
    M=D

    @32
    D=A
    @address
    M=D+M

    @rows
    M=M-1
    D=M

    @ROW_LOOP
    D;JGT

    @LOOP
    0;JMP