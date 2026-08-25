as = nasm
ld = x86_64-elf-ld
c = x86_64-elf-gcc

ldflags := -Tuser_program_template.ld
cflags := -m64 -I include -ffreestanding -nostdlib -c -g

output_img := bin/shell.elf

obj = obj/entry.s obj/main.o obj/stdout.o obj/syscalls.o obj/programs.o obj/slop.o obj/stdmem.o obj/signals.o

src := src/entry.s src/main.c src/include/stdout.c src/include/syscalls.c src/include/programs.c src/include/slop.c src/include/stdmem.c src/include/signals.c

all: clean build link

clean:
	rm -rf bin/*
	rm -rf obj/*

build: src
	${c} ${cflags} src/entry.s -o obj/entry.s
	${c} ${cflags} src/main.c -o obj/main.o
	${c} ${cflags} src/include/slop.c -o obj/slop.o
	${c} ${cflags} src/include/syscalls.c -o obj/syscalls.o
	${c} ${cflags} src/include/stdout.c -o obj/stdout.o
	${c} ${cflags} src/include/stdmem.c -o obj/stdmem.o
	${c} ${cflags} src/include/programs.c -o obj/programs.o
	${c} ${cflags} src/include/signals.c -o obj/signals.o

link ${kernel_obj} ${drivers_obj}:
	${ld} ${ldflags} -o ${output_img} ${obj}
	patchelf --set-os-abi Linux ${output_img} 