NASM ?= nasm
CC   ?= gcc
GDB  ?= gdb

NASMFLAGS = -f elf64 -g -F dwarf
BUILD_DIR = build

.PHONY: all run gdb clean

all: $(BUILD_DIR)/prac06 $(BUILD_DIR)/fib

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/%.o: src/%.asm | $(BUILD_DIR)
	$(NASM) $(NASMFLAGS) $< -o $@

$(BUILD_DIR)/prac06: $(BUILD_DIR)/prac06.o
	$(CC) -no-pie $< -o $@

$(BUILD_DIR)/fib: $(BUILD_DIR)/fib.o
	$(CC) -no-pie $< -o $@

run: all
	@echo "=== prac06 (Практика) ==="
	./$(BUILD_DIR)/prac06
	@echo "=== fib (ДЗ: рекурсия) ==="
	./$(BUILD_DIR)/fib

gdb: all
	$(GDB) -ex "break sum_range" -ex "run" -ex "info registers rsp rbp" -ex "x/8gx $$rsp" ./$(BUILD_DIR)/prac06

clean:
	rm -rf $(BUILD_DIR)
