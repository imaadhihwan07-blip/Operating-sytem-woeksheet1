%include "asm_io.inc"

segment .data
    prompt_start db "Enter the start number: ",0
    prompt_end db "Enter the end number: ",0
    result_msg db "Sum of numbers in range: ",0
    error_msg db "Error: enter a valid range from 1 to 100.",10,0

segment .bss
    start_num resd 1
    end_num resd 1

segment .text
    global asm_main

asm_main:
    enter 0,0
    pusha

    mov eax,prompt_start
    call print_string
    call read_int
    mov [start_num],eax

    mov eax,prompt_end
    call print_string
    call read_int
    mov [end_num],eax

    mov eax,[start_num]
    cmp eax,1
    jl invalid_range

    cmp eax,100
    jg invalid_range

    mov ebx,[end_num]
    cmp ebx,1
    jl invalid_range

    cmp ebx,100
    jg invalid_range

    cmp eax,ebx
    jg invalid_range

    mov ecx,[end_num]
    sub ecx,[start_num]
    inc ecx

    mov eax,[start_num]
    mov ebx,0

sum_loop:
    add ebx,eax
    inc eax
    loop sum_loop

    mov eax,result_msg
    call print_string

    mov eax,ebx
    call print_int
    call print_nl
    jmp finish

invalid_range:
    mov eax,error_msg
    call print_string

finish:
    popa
    mov eax,0
    leave
    ret
