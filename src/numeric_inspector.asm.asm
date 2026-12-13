section .data
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37
    MULTIPLIER equ 3
section .bss
    byte_copy       resq 1
    word_copy       resq 1
    dword_copy      resq 1
    qword_copy      resq 1
    first_copy      resq 1
    second_copy     resq 1
    sum_result      resq 1
    sub_result      resq 1
    mul_result      resq 1
    quotient        resq 1
    remainder       resq 1
    signed_result   resq 1
section .text
    global main
main:
    push rbp
    mov rbp, rsp
    movzx r8, byte [rel byte_value]
    movzx r9, word [rel word_value]
    mov r10d, [rel dword_value]
    mov r11, [rel qword_value]
    mov rax, [rel first_number]
    mov rcx, [rel second_number]
    mov [rel byte_copy], r8
    mov [rel word_copy], r9
    mov [rel dword_copy], r10
    mov [rel qword_copy], r11
    mov [rel first_copy], rax
    mov [rel second_copy], rcx
    mov rax, [rel first_number]
    mov rcx, [rel second_number]
    add rax, rcx
    mov [rel sum_result], rax
    mov rax, [rel first_number]
    sub rax, rcx
    mov [rel sub_result], rax
    mov rax, [rel first_number]
    imul rax, rcx
    mov [rel mul_result], rax
    mov rax, [rel first_number]
    xor rdx, rdx
    div rcx
    mov [rel quotient], rax
    mov [rel remainder], rdx
    mov rax, [rel signed_number]
    add rax, rcx
    mov [rel signed_result], rax
    xor eax, eax
    pop rbp
    ret