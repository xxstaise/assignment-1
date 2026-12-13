section .data
    number dq 67
section .bss
    result resq 1
section .text
    global main
main:
    ; Set up the stack frame
    push rbp
    mov rbp, rsp
    ; Transfer the value from memory to a register
    mov rax, [rel number]
    ; Store the value in memory
    mov [rel result], rax
    ; Finish the program
    xor eax, eax
    pop rbp
    ret