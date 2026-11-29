`timescale 10ns/10ns

module cpu_tb;

    parameter PROG = "programs/build/rv32i_test";

    logic clk = 1'b0;
    logic LED;
    logic RGB_R;
    logic RGB_G;
    logic RGB_B;

    top #(
        .PROG (PROG)
    ) dut (
        .clk   (clk),
        .LED   (LED),
        .RGB_R (RGB_R),
        .RGB_G (RGB_G),
        .RGB_B (RGB_B)
    );

    always begin
        #4 clk = ~clk;
    end

    initial begin
        $dumpfile("cpu_tb.vcd");
        $dumpvars(0, cpu_tb);
        #100;
        $display("state=%0d PC=%h IR=%h",
                 dut.u_cpu.state, dut.u_cpu.PC, dut.u_cpu.IR);
        $finish;
    end

endmodule
