CC     = gcc
CFLAGS = -Wall -Wextra -g

all: process_creation output_program simple_program

# Exercise 1
process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

# Exercise 5: two files compiled separately, then linked
file1.o: file1.c
	$(CC) $(CFLAGS) -c file1.c -o file1.o

file2.o: file2.c
	$(CC) $(CFLAGS) -c file2.c -o file2.o

output_program: file1.o file2.o
	$(CC) file1.o file2.o -o output_program

# Exercise 6
simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	@echo "=== Exercise 1: process_creation ==="
	./process_creation
	@echo "=== Exercise 5: output_program (linker) ==="
	./output_program
	@echo "=== Exercise 6: simple_program (loader) ==="
	./simple_program
	@echo "--- ldd simple_program ---"
	ldd simple_program

clean:
	rm -f process_creation output_program simple_program *.o

.PHONY: all run clean
