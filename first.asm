section .data
section .text

global _start

_start:
	xor rdx, rdx 	
    mov rdi, 0            

	mov eax , 0b1010
	mov ebx , 0b1100
	and eax , ebx
	mov eax , 0b1010
	mov ebx , 0b1100
	or eax , ebx
	NOT eax	
            

    mov rdi, rax          
    mov rax, 0x2000001    
    syscall
