# Extension modules

The MAC, requantizer, scratchpad, FIFO, interrupt and buffer selector are standalone RTL building blocks. They are not connected to the original neotpu core yet. The scratchpad has synchronous read latency; bank it to supply parallel operands. The FIFO uses conservative full/empty gating. The buffer selector requires the caller to ensure both producer and consumer have finished before swapping. Requantization currently uses arithmetic shift and saturation, not general scale or rounding. Verify each module before integrating it into the accelerator datapath.
