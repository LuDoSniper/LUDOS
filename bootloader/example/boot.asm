; boot.asm - boot sector minimal (BIOS) that prints text in VGA text mode
; Assemble: nasm -f bin boot.asm -o boot.bin
; Run: qemu-system-x86_64 -drive format=raw,file=boot.bin

BITS 16
ORG 0x7C00

start:
	; (optionnel) mise en place d'un segment "propre"
	xor ax, ax
	mov ds, ax
	mov es, ax

	; Adresse VGA text mode : segment 0xB800
	mov ax, 0xB800
	mov es, ax

	; Ecrire "HELLO OS" en haut à gauche
	; Chaque caractère = 2 octets : [ASCII][attribut couleur]
	xor di, di

	mov si, msg
.print:
	lodsb		; AL = $SI, SI++
	cmp al, 0
	je .done
	mov ah, 0x0F	; attribut: blanc sur noir
	stosw		; ecrit AX (AL+AH) dans ES:DI puis DI+=2
	jmp .print

.done:
	cli
.hang:
	hlt
	jmp .hang

msg db "HELLO OS (boot sector)", 0

; Padding jusqu'à 510 octets
times 510-($-$$) db 0
dw 0xAA55
