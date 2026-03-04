BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax

	mov ah, 0x0F
	mov si, hello
	call print_string

	mov di, 160
	mov ah, 0x0E
	mov si, world
	call print_string

	mov ah, 0x0C
	mov si, end
	call print_string

	jmp $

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

hello db "HELLO", 0
world db "WORLD", 0
end db "!", 0

times 510-($-$$) db 0
dw 0xAA55
