global _start

section .text
_start:
	mov rcx, 5
	.loop:
		cmp rcx, 0
		je .endloop

		call printdot
		dec rcx
		jmp .loop

	.endloop:
		mov rax, 60	; exit
		mov rdi, 0	; exit code 0 -> ok
		syscall

printdot:
	mov rax, 1		; write
	mov rdi, 1		; fd=1 (stdout)
	mov rsi, dot		; text
	mov rdx, dot_len	; text len
	push rcx		; save rcx cuz syscall overrides rcx
	syscall
	pop rcx			; restore rcx
	ret

section .data
dot db ".", 10
dot_len equ $ - dot
