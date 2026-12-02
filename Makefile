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
test: model driver rtl cpu-test bridge-test performance-test
clean:
	rm -rf build

.PHONY: cpu-test bridge-test performance-test
cpu-test:
	mkdir -p build
	$(CC) -std=c11 -Wall -Wextra -Werror sw/neotpu.c tests/test_cpu.c -o build/test_cpu
	./build/test_cpu
bridge-test:
	mkdir -p build
	iverilog -g2012 -s tb_bridge -o build/tb_bridge rtl/neotpu.v integration/neotpu_bridge.v tests/tb_bridge.v
	vvp build/tb_bridge
performance-test:
	python3 tests/test_performance.py
