BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax

	mov ax, 0xB800
	mov es, ax
	mov di, 0

	mov ah, 0x0F
	mov al, 'A'

	mov [es:di], ax

	jmp $

times 510-($-$$) db 0
dw 0xAA55
