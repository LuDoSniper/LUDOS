global _start

section .text
_start:
	mov rcx, 5
	.loop:
		cmp rcx, 0
		je .endloop

		dec rcx
		jmp .loop

	.endloop:	
		cmp rcx, 0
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


; print(rdi: msg, rsi: msg_len)
print:
	mov rax, 1		; write
	mov rdx, rsi		; msg_len
	mov rsi, rdi		; msg
	mov rdi, 1		; fd=1 (stdout)
	syscall
	ret

section .data
msg_ok db "OK", 10
msg_ok_len equ $ - msg_ok

msg_ko db "KO", 10
msg_ko_len equ $ - msg_ko
