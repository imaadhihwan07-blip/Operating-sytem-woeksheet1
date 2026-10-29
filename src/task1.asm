
%include "asm_io.inc"

section .data
    number1 dd 5
    number2 dd 6

section .text
    global asm_main

asm_main:
    enter 0, 0

    mov eax, [number1]
    add eax, [number2]
    call print_int
    call print_nl

    mov eax, 0
    leave
    ret

