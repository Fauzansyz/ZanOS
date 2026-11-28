CC = clang
LD = $(shell if command -v ld.lld >/dev/null 2>&1; then command -v ld.lld; elif [ -x /opt/rust/rustup/toolchains/1.99.0-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld ]; then echo /opt/rust/rustup/toolchains/1.99.0-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld; else echo ld.lld; fi)
CFLAGS = -target arm-none-eabi -mcpu=cortex-m3 -ffreestanding -mthumb -Iinclude -Iinclude/lwip
SRC = $(shell find src -name "*.c" | grep -v "ppp" | grep -v "slipif")
OBJ = $(SRC:.c=.o)
BOOT = boot/start.o

all: kernel.elf

kernel.elf: $(OBJ) $(BOOT) linker.ld
	$(LD) -nostdlib -T linker.ld $(BOOT) $(OBJ) -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

boot/start.o: boot/start.S
	$(CC) $(CFLAGS) -c $< -o $@

run:
	qemu-system-arm -M lm3s6965evb -nographic -kernel kernel.elf

clean:
	find src -name "*.o" -delete
	rm -f boot/*.o kernel.elf