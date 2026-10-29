%include "asm_io.inc"

segment .data
    message db "Sum of numbers 1 to 100: ",0

segment .bss
    numbers resd 100

segment .text
    global asm_main

asm_main:
    enter 0,0
    pusha

    mov ecx,100
    mov eax,1
    mov edi,numbers

fill_array:
    mov [edi],eax
    add eax,1
    add edi,4
    loop fill_array

    mov ecx,100
    mov edi,numbers
    mov ebx,0

sum_array:
    add ebx,[edi]
    add edi,4
    loop sum_array

    mov eax,message
    call print_string

    mov eax,ebx
    call print_int
    call print_nl

    popa
    mov eax,0
    leave
    ret
