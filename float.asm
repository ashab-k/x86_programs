section .data
    x dd 3.14
    y dd 2.1

section .text

global _start

_start: 
    movss xmm0, [rel x]
    movss xmm1, [rel y]
    addss xmm0, xmm1
    mov ebx,1

    mov rax, 0x2000001
    syscall