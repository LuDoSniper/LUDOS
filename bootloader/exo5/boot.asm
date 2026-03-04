BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax
	
	mov si, msg
	mov ah, 0x0F
	call print_string

	jmp $

print_string:
	.loop:
		mov al, [ds:si]

		cmp al, 0
		je .endloop

		cmp al, 10
		jne .bad
		; good
			push ax		; in order to save ah

			; DI = ((DI / 160) + 1) * 160
			mov ax, di
			xor dx, dx
			mov bx, 160
			div bx		; AX = DI/160, DX = DI%160

			add ax, 1
			mul bx

			mov di, ax
			pop ax		; restore ah

			jmp .endif
		.bad:
			mov [es:di], ax
			add di, 2
		.endif:
		inc si

		jmp .loop
	.endloop:	
	ret

msg db "HELLO", 10, "WORLD", 0

times 510-($-$$) db 0
dw 0xAA55
