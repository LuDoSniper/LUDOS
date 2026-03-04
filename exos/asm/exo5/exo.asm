global _start

section .text
_start:
	mov rax, 111
	mov rbx, 222
	push rax
	push rbx
	pop rax
	pop rbx

	mov rdi, msg_rax_test
	mov rsi, msg_rax_test_len
	call print
	cmp rax, 222
	jne .rax_bad
	; rax good
		mov rdi, msg_ok
		mov rsi, msg_ok_len
		call print
		jmp .end_rax_test
	.rax_bad:
		mov rdi, msg_ko
		mov rsi, msg_ko_len
		call print
	.end_rax_test:	

	mov rdi, msg_rbx_test
	mov rsi, msg_rbx_test_len
	call print
	cmp rbx, 111
	jne .rbx_bad
	; rbx good
		mov rdi, msg_ok
		mov rsi, msg_ok_len
		call print
		jmp .end_rbx_test
	.rbx_bad:
		mov rdi, msg_ko
		mov rsi, msg_ko_len
		call print
	.end_rbx_test:

	mov rax, 60	; exit
	mov rdi, 0	; exit code 0 -> ok
	syscall

; print(msg, msg_len)
print:
	push rax
	push rbx

	mov rax, 1	; write
	mov rdx, rsi	; text len
	mov rsi, rdi	; text
	mov rdi, 1	; fd=1 (stdout)
	syscall

	pop rbx
	pop rax
	ret

section .data
msg_ok db "OK", 10
msg_ok_len equ $ - msg_ok

msg_ko db "KO", 10
msg_ko_len equ $ - msg_ko

msg_rax_test db "Test RAX:", 10
msg_rax_test_len equ $ - msg_rax_test

msg_rbx_test db "Test RBX:", 10
msg_rbx_test_len equ $ - msg_rbx_test
