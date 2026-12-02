# Performance methodology

For an S by S array, peak throughput is S² MAC per clock. The starter schedules 3S−1 clocks per square tile. For M by K times K by N, tile count is ceil(M/S) ceil(K/S) ceil(N/S). Useful MAC utilization is MKN divided by tile count times (3S−1) times S². The host writes two tiles and reads one result tile per launch. The analytical model excludes polling, loop overhead and bus contention; it is not a measured speedup.

Measure CPU and offload paths with the same inputs and clock. Include transfers in end-to-end latency. Report FPGA resource usage and achieved timing separately.
