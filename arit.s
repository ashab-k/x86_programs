section .data

section .text

global _start

_start:
	mov rax , 0x2000001
	mov ebx , 2
	mov ecx, 2
	add ebx, ecx
	syscall
