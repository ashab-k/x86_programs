section .data
section .text

global _start

_start: 
    mov rdi , 0

    mov eax,2
    mov ebx,2
    cmp eax,ebx
    jl lesser
    jmp end    
lesser:
    mov rdi , rax
    mov rax , 0x2000001
    syscall
end:
    mov rax , 0x2000001
    syscall