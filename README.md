# Traffic Light FSM

An educational SystemVerilog finite-state machine for a three-stage traffic signal. The module uses an active-low asynchronous reset and advances only when a one-cycle tick enable is asserted.

## State sequence

Reset starts at RED. Each tick advances RED → GREEN → YELLOW → RED. Drive tick from a clock-enable timer to set the real-time duration of each phase; this module intentionally leaves timing policy outside the FSM.

## Interface

- clk: system clock
- rst_n: active-low asynchronous reset
- tick: one-cycle advance enable
- red, yellow, green: one-hot lamp outputs

## Files

- traffic_light_fsm.sv: synthesizable controller
- traffic_light_fsm_tb.sv: directed simulation testbench checking reset and repeated sequence

## Run

With Icarus Verilog:

~~~sh
iverilog -g2012 -s traffic_light_fsm_tb traffic_light_fsm.sv traffic_light_fsm_tb.sv -o traffic_sim
vvp traffic_sim
~~~

Expected output: PASS: traffic-light FSM sequence.

This is an educational RTL demonstration. It does not include pedestrian inputs, safety interlocks, or a board-specific clock divider.
