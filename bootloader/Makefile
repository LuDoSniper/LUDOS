ASM=nasm
EMU=qemu-system-x86_64

all: disk.img

boot.bin: boot.asm
	$(ASM) -f bin boot.asm -o boot.bin -Werror

stage2.bin: stage2.asm
	$(ASM) -f bin stage2.asm -o stage2.bin -Werror

disk.img: boot.bin stage2.bin	
	dd if=/dev/zero of=disk.img bs=512 count=2
	dd if=boot.bin of=disk.img bs=512 count=1 conv=notrunc
	dd if=stage2.bin of=disk.img bs=512 seek=1 count=1 conv=notrunc

run-bootloader: boot.bin
	$(EMU) -drive format=raw,file=boot.bin

run: disk.img
	$(EMU) -drive format=raw,file=disk.img

clean:
	rm -f boot.bin stage2.bin disk.img

.PHONY: all run run-bootloader clean
