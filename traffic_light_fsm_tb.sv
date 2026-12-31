module traffic_light_fsm_tb;
    logic clk = 1'b0;
    logic rst_n = 1'b0;
    logic tick = 1'b0;
    logic red, yellow, green;

    traffic_light_fsm dut (.*);
    always #5 clk = ~clk;

    task automatic expect_lights(input logic [2:0] expected);
        if ({red, yellow, green} !== expected)
            $fatal(1, "expected lights %b, got %b", expected, {red, yellow, green});
    endtask

    task automatic advance;
        begin
            @(negedge clk); tick = 1'b1;
            @(posedge clk); #1; tick = 1'b0;
        end
    endtask

    initial begin
        #1; expect_lights(3'b100); // asynchronous reset selects RED
        @(negedge clk); rst_n = 1'b1;
        advance(); expect_lights(3'b001); // RED -> GREEN
        advance(); expect_lights(3'b010); // GREEN -> YELLOW
        advance(); expect_lights(3'b100); // YELLOW -> RED
        advance(); expect_lights(3'b001); // cycle repeats
        $display("PASS: traffic-light FSM sequence");
        $finish;
    end
endmodule
