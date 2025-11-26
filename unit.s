section .bss

	num: resb 3
section .text

global _start

_start:
	mov rax , 0x2000001
	mov bl ,1
	mov [ rel num],bl
	mov [rel num+1] , bl
	mov [rel num+2] , bl
	syscall
