; exo1.asm (Linux x86_64)
; Objectif: faire un calcul en registres puis afficher "OK\n"

global _start

section .text
_start:
	mov rax, 5
	mov rbx, 7
	add rax, rbx		; rax = 12 (on ne l'affiche pas encore)

	; Affiche "OK\n"
	mov rax, 1		; syscall write
	mov rdi, 1		; fd=1 (stdout)
	mov rsi, msg		; adresse du texte
	mov rdx, msg_len	; longueur
	syscall

	; exit(0)
	mov rax, 60
	xor rdi, rdi
	syscall

section .data
msg db "OK", 10
msg_len equ $ - msg
