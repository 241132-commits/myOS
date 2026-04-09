ASM = nasm
EMU = qemu-system-i386

all:
	$(ASM) -f bin boot.asm -o boot.bin

run: all
	$(EMU) -drive format=raw,file=boot.bin

clean:
	rm -f *.bin