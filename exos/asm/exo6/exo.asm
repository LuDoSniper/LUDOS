global _start

section .text
_start:
	mov rdi, 10
	mov rsi, 20
	call add2

	cmp rax, 30
	jne .bad
	; good
		mov rdi, msg_ok
		mov rsi, msg_ok_len
		call print
		jmp .exit
	.bad:
		mov rdi, msg_ko
		mov rsi, msg_ko_len
		call print
	.exit:
		mov rax, 60	; exit
		mov rdi, 0	; exit code 0 -> ok
		syscall

; add2(x, y) -> x+y	
add2:
	mov rax, rdi
	add rax, rsi
	ret

print:
	push rax

	mov rax, 1	; write
	mov rdx, rsi	; text len
	mov rsi, rdi	; text
	mov rdi, 1	; fd=1  (stdout)
	syscall

	pop rax
	ret

section .data
msg_ok db "OK", 10
msg_ok_len equ $ - msg_ok

msg_ko db "KO", 10
msg_ko_len equ $ - msg_ko
