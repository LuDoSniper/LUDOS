global _start

section .text
_start:
	mov rax, 1		; write
	mov rdi, 1		; fd=1 (stdout)
	mov rsi, msg		; text
	mov rdx, msg_len	; text len
	syscall

	mov rax, 60		; exit
	xor rdi, rdi		; exit code = 0 -> ok
	syscall

section .data
msg db "HELLO", 10
msg_len equ $ - msg
