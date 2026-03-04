BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax

	call clear_screen
	mov si, msg
	xor di, di
	call print_string

	jmp $

clear_screen:
	mov ah, 0x0F
	mov al, ' '
	xor di, di

	mov cx, 2000
	.loop:
		cmp cx, 0
		je .endloop

		mov [es:di], ax
		add di, 2
		dec cx
		jmp .loop
	.endloop:
	ret

print_string:
	.loop:
		mov al, [ds:si]
		cmp al, 0
		je .endloop
		
		mov [es:di], ax
		add di, 2
		inc si

		jmp .loop
	.endloop:
	ret

msg db "READY", 0

times 510-($-$$) db 0
dw 0xAA55
