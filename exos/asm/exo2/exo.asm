global _start

section .text
_start:
	mov rax, 10
	mov rbx, 20
	add rax, rbx

	cmp rax, 30
	jne .bad

	.good:
		mov rax, 1		; write
		mov rdi, 1		; fd=1 (stdout)
		mov rsi, msg_ok		; text
		mov rdx, msg_ok_len	; text len
		syscall
		jmp .exit
	.bad:
		mov rax, 1		; write
		mov rdi, 1		; fd=1 (stdout)
		mov rsi, msg_ko		; text
		mov rdx, msg_ko_len	; text len
		syscall
	
	.exit:
		mov rax, 60	; exit
		xor rdi, rdi	; exit return 0
		syscall

section .data
msg_ok db "OK", 10
msg_ok_len equ $ - msg_ok

msg_ko db "KO", 10
msg_ko_len equ $ - msg_ko
