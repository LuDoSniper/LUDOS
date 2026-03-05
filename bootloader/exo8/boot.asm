BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax

	mov ax, 123
	call print_int

	xor ax, ax
	call print_int

	jmp $

print_int:
	cmp ax, 0
	je .print0

	xor cx, cx
	.divloop:
		xor dx, dx
		mov bx, 10
		div bx		; AX=AX/10 DX=AX%10

		push dx
		inc cx
		cmp ax, 0
		jne .divloop
	
	.printloop:
		pop ax
		add al, 48
		mov ah, 0x0F

		mov [es:di], ax
		add di, 2

		dec cx
		cmp cx, 0
		jne .printloop

	.print0:
		mov al, 48
		mov ah, 0x0F

		mov [es:di], ax
	ret

times 510-($-$$) db 0
dw 0xAA55
