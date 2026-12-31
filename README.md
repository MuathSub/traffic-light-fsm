# Traffic Light FSM

I implemented a three-state traffic signal controller in SystemVerilog. It uses an active-low asynchronous reset and advances on a one-cycle tick input.

## State sequence

Reset starts at RED. Each tick advances RED → GREEN → YELLOW → RED. The tick input can be driven by a clock-enable timer to control the phase duration.

## Interface

- clk: system clock
- rst_n: active-low asynchronous reset
- tick: one-cycle advance enable
- red, yellow, green: one-hot lamp outputs

## Files

- traffic_light_fsm.sv: synthesizable controller
- traffic_light_fsm_tb.sv: directed testbench for reset and repeated state transitions

## Run

With Icarus Verilog:

~~~sh
iverilog -g2012 -s traffic_light_fsm_tb traffic_light_fsm.sv traffic_light_fsm_tb.sv -o traffic_sim
vvp traffic_sim
~~~

Expected output: PASS: traffic-light FSM sequence.
