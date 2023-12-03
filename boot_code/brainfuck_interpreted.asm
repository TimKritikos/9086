
ORG 0xF000
mov sp,#STACK
call INIT_INT_VECT_TABLE
INCLUDE brainfuck_interpreter_v0.asm

 .BLKB 200
STACK:
INCLUDE dos_layer.asm

prog:
INCLUDE hello_9086.bf.asm

.ORG 0xFFF0
MOV AX,#0xF000
JMP AX
