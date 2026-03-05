BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax

	mov ax, 0x3B5F
	call print_hex

	jmp $

print_hex:
	mov cx, 4
	.loop:
		cmp cx, 0
		je .endloop

		mov bx, ax
		and ax, 0x000F
		mov ah, 0x0F
		
		cmp al, 9
		jg .char
		; digit
			add al, 48
			jmp .end
		.char:
			add al, 55
		.end:

		push ax
		mov ax, bx

		shr ax, 4
		dec cx
		jmp .loop
	.endloop:

	mov cx, 4
	.printloop:
		cmp cx, 0
		je .endprintloop

		pop ax
		mov [es:di], ax
		
		add di, 2
		dec cx
		jmp .printloop
	.endprintloop:
	ret

times 510-($-$$) db 0
dw 0xAA55
