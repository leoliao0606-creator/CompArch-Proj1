`timescale 1ns / 1ps

module cpu_tb;
    logic clk;
    logic reset;

    // Instantiate the Top Module
    top u_top (
        .clk(clk),
        .reset(reset)
    );

    // Clock Generation (10ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Expected Values Array (32 registers)
    logic [31:0] expected_regs [0:31];

    // String to hold the expect file path
    string expect_file;
    int errors;

    // Main Test Sequence
    initial begin
        errors = 0;
        
        // Generate waveform file for GTKWave
        $dumpfile("build/cpu_sim.vcd");
        $dumpvars(0, cpu_tb);

        if (!$value$plusargs("EXPECT=%s", expect_file)) begin
            expect_file = "programs/test_alu_i.expect"; // Fallback default
            $display("Note: No +EXPECT argument provided. Defaulting to %s", expect_file);
        end

        // Load the expect file
        $readmemh(expect_file, expected_regs);

        // Reset sequence
        reset = 1;
        #10 reset = 0;

        // Wait for the program to finish
        wait (u_top.u_cpu.state == u_top.u_cpu.HALT); 
        
        // Add a small delay to ensure the final write-back cycle completes
        #10;

        // Verification
        $display("\n--- Simulation Finished. Verifying Registers ---");
        for (int i = 0; i < 32; i++) begin
            // Skip verification if the expect file has 'x'
            if (expected_regs[i] !== 32'hxxxxxxxx) begin
                if (u_top.u_cpu.u_rf.regs[i] !== expected_regs[i]) begin
                    $display("FAIL: reg[%0d] = %8h, expected = %8h", i, u_top.u_cpu.u_rf.regs[i], expected_regs[i]);
                    errors++;
                end else begin
                    $display("PASS: reg[%0d] = %8h", i, expected_regs[i]);
                end
            end
        end

        if (errors == 0) begin
            $display("RESULT: ALL TESTS PASSED!\n");
        end else begin
            $display("RESULT: %0d TESTS FAILED.\n", errors);
        end
        
        $finish;
    end

    // Timeout Safety Net
    initial begin
        #100000; 
        $display("\nTIMEOUT ERROR: Simulation ran too long! Check for infinite loops or missing HALT transition.");
        $finish;
    end

endmodule