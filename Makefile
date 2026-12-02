CC ?= gcc
.PHONY: test model driver rtl clean
model:
	python3 tests/model.py
driver:
	mkdir -p build
	$(CC) -std=c11 -Wall -Wextra -Werror -c sw/neotpu.c -o build/neotpu.o
rtl:
	mkdir -p build
	iverilog -g2012 -s tb -o build/tb rtl/neotpu.v tests/tb.v
	vvp build/tb
test: model driver rtl
clean:
	rm -rf build
