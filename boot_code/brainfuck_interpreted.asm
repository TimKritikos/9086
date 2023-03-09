.ORG 0x84           ; INT 21
DW 0xFFFF           ; Code Segment
DW PRINT_INT_HANDLE ; Program Counter

ORG 0x100
mov sp,#STACK
INCLUDE brainfuck_interpreter_v0.asm

PRINT_INT_HANDLE:
push AX
MOV AL,DL
out byte #0xA5
POP AX
iret

 .BLKB 200
STACK:

prog:
INCLUDE hello_9086.bf.asm

.ORG 0xFFF0
MOV AX,#0x0100
JMP AX
