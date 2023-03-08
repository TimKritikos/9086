ORG 0x100
INCLUDE brainfuck_interpreter_v0.asm

prog:
INCLUDE hello_9086.bf.asm

.ORG 0xFFF0
MOV AX,#0x0100
JMP AX
