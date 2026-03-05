BITS 16
ORG 0x7C00

_start:
	xor ax, ax
	mov ds, ax
	mov di, ax

	mov ax, 0xB800
	mov es, ax

	mov si, msg
	call puts

	jmp $

; --------------------- ;
; print: print string	;
; si: string address	;
; --------------------- ;
puts:
	; save al, si
	push ax
	push si
	.loop:
		mov al, [ds:si]
		cmp al, 0
		je .end

		call putc
		inc si
		jmp .loop
	.end:
	; restore al, si
	pop si
	pop ax
	ret

; --------------------- ;
; putc: print a char	;
; al:	char to print	;
; --------------------- ;
putc:
	; save ax, bx, dx
	push ax
	push bx
	push dx

	cmp al, 10
	jne .notlf
	.lf:
		call calc_rowcol

		add ax, 1
		mov bx, 160
		mul bx

		mov di, ax
		jmp .end
	.notlf:
	cmp al, 13
	jne .notcr
	; cr
		call calc_rowcol

		sub di, dx
		jmp .end
	.notcr:
	mov ah, 0x0F
	mov [es:di], ax
	add di, 2

	; if di % 160 == 0 -> change line (lf)
	call calc_rowcol
	cmp dx, 0
	je .lf

	.end:

	; restore ax, bx, dx
	pop dx
	pop bx
	pop ax
	ret

; ------------------------------------- ;
; calc_rowcol: calc di in ax and dx	;
; ret ax: di/160			;
; ret dx: di%160			;
; ------------------------------------- ;
calc_rowcol:
	push bx ; save bx
	xor dx, dx
	mov ax, di
	mov bx, 160
	div bx
	pop bx ; restore bx
	ret

msg db "HELLO", 13, "WORLD", 10, "NEXT", 0

times 510-($-$$) db 0
dw 0xAA55
