section .data

	num: db 1
	num2: db 2
section .text

global _start

_start: 
	mov rax,0x2000001
	mov rbx, [rel num] 
	mov rcx, [rel num2]
	syscall

