BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax

	mov ah, 0x0F
	mov si, msg
	.loop:
		mov al, [si]

		cmp al, 0
		je .endloop

		mov [es:di], ax

		add di, 2
		inc si
		jmp .loop
	.endloop:

	jmp $

msg db "HELLO", 0

times 510-($-$$) db 0
dw 0xAA55
