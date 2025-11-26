section .data
section .text

global _start

_start:
  mov rax , 0x2000001
  mov bl , 0b11111111 
  mov cl, 0b0001
  mov bh , 0
  add bl , cl
  adc bh , 0
  syscall

