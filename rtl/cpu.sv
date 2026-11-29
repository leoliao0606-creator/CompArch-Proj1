
// PART B: NEXT PC SELECTION LOGIC
// Calculates the next PC based on the pc_sel signal from control.sv.
// br_taken comes from your branch_cmp.sv module.

logic [31:0] next_pc;

always_comb begin
    case (pc_sel)
        // PC4: Default sequential execution
        3'b000: next_pc = pc + 4; 
        
        // BRANCH: Add immediate if branch condition is met, else PC+4
        3'b001: next_pc = br_taken ? (pc + imm_ext) : (pc + 4); 
        
        // JAL: Unconditional jump relative to current PC
        3'b010: next_pc = pc + imm_ext; 
        
        // JALR: Jump to address calculated in EXECUTE stage, clearing lowest bit
        3'b011: next_pc = alu_out & 32'hFFFFFFFE; 
        
        // Default fallback
        default: next_pc = pc + 4;
    endcase
end


// PART B: MEMORY & WRITE-BACK SIGNALS

// Write to Data Memory only during the MEM state
assign dmem_wren = (state == MEM) && mem_we; 

// Write to Register File only during the WB (Write-Back) state
assign rf_wen = (state == WB) && rf_we;