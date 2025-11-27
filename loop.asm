section .data
    list db 1,2,3,4
    list_len equ 4

section .text 
global _start
_start:
    xor rax, rax        
    xor rcx, rcx      
    
loop:
    lea rsi, [rel list]
    movzx rbx, byte [rsi + rax] 
    add rcx, rbx       
    inc rax             ; increment index
    cmp rax, list_len   ; compare full 64-bit register
    jl loop             ; jump if less than length
    
end: 
    mov rdi, rcx        
    mov rax, 0x2000001  
    syscall