NASM = nasm
CC = gcc
CFLAGS = -m32 -no-pie
ASMFLAGS = -f elf -I src/

all: task1 task1_2 task2_1 task2_2 task2_3

task1: src/task1.asm src/asm_io.o src/driver.o
	$(NASM) $(ASMFLAGS) src/task1.asm -o src/task1.o
	$(CC) $(CFLAGS) src/driver.o src/task1.o src/asm_io.o -o src/task1

task1_2: src/task1_2.asm src/asm_io.o src/driver.o
	$(NASM) $(ASMFLAGS) src/task1_2.asm -o src/task1_2.o
	$(CC) $(CFLAGS) src/driver.o src/task1_2.o src/asm_io.o -o src/task1_2

task2_1: src/task2_1.asm src/asm_io.o src/driver.o
	$(NASM) $(ASMFLAGS) src/task2_1.asm -o src/task2_1.o
	$(CC) $(CFLAGS) src/driver.o src/task2_1.o src/asm_io.o -o src/task2_1

task2_2: src/task2_2.asm src/asm_io.o src/driver.o
	$(NASM) $(ASMFLAGS) src/task2_2.asm -o src/task2_2.o
	$(CC) $(CFLAGS) src/driver.o src/task2_2.o src/asm_io.o -o src/task2_2

task2_3: src/task2_3.asm src/asm_io.o src/driver.o
	$(NASM) $(ASMFLAGS) src/task2_3.asm -o src/task2_3.o
	$(CC) $(CFLAGS) src/driver.o src/task2_3.o src/asm_io.o -o src/task2_3

src/asm_io.o: src/asm_io.asm src/asm_io.inc
	$(NASM) $(ASMFLAGS) src/asm_io.asm -o src/asm_io.o

src/driver.o: src/driver.c
	$(CC) $(CFLAGS) -c src/driver.c -o src/driver.o

clean:
	rm -f src/*.o src/task1 src/task1_2 src/task2_1 src/task2_2 src/task2_3

.PHONY: all clean
