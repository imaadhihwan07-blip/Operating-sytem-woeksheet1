
%include "asm_io.inc"

extern scanf
extern printf
    popa
    mov eax, 0
    leave
    ret
%include "asm_io.inc"

extern scanf
extern printf

segment .data
    prompt_name db "Enter your name: ",0
    prompt_count db "How many welcome messages? ",0
    name_format db "%99s",0
    welcome_format db "Welcome, %s",10,0
    error_msg db "Error: number must be greater than 50 and less than 100.",10,0

segment .bss
    name resb 100
    count resd 1

segment .text
    global asm_main

asm_main:
    enter 0,0
    pusha

    mov eax,prompt_name
    call print_string

    push name
    push name_format
    call scanf
    add esp,8

    mov eax,prompt_count
    call print_string
    call read_int
    mov [count],eax

    cmp eax,50
    jle invalid_input

    cmp eax,100
    jge invalid_input

    mov ecx,[count]

welcome_loop:
    push ecx
    push name
    push welcome_format
    call printf
    add esp,8
    pop ecx
    loop welcome_loop

    jmp finish

invalid_input:
    mov eax,error_msg
    call print_string

finish:
    popa
    mov eax,0
    leave
    ret
