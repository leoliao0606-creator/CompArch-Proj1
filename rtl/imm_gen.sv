`timescale 1ns / 1ps

module imm_gen (
    input  logic [31:0] inst,    // The full 32-bit instruction from the IR
    input  logic [2:0]  imm_src, // 3-bit control signal from your control.sv
    output logic [31:0] imm_ext  // The 32-bit sign-extended immediate value
);

    always_comb begin
        case (imm_src)
            
            // I-Type: Loads, jalr, and I-type ALU 
            // Extracted from inst[31:20]
            
            3'b000: imm_ext = { {20{inst[31]}}, inst[31:20] };
            
            
            // S-Type: Stores (sb, sh, sw)
            // Extracted from inst[31:25] and inst[11:7]
            3'b001: imm_ext = { {20{inst[31]}}, inst[31:25], inst[11:7] };
            
            // B-Type: Branches (beq, bne, blt, etc.)
            // Scrambled bits with an implicit 0 at the end (must multiply by 2)
            3'b010: imm_ext = { {20{inst[31]}}, inst[7], inst[30:25], inst[11:8], 1'b0 };
            
        
            // U-Type: lui, auipc
            // Upper 20 bits, with the lower 12 bits filled with zeros
            3'b011: imm_ext = { inst[31:12], 12'b0 };
            
        
            // J-Type: jal
            // Scrambled bits with an implicit 0 at the end (must multiply by 2)
            3'b100: imm_ext = { {12{inst[31]}}, inst[19:12], inst[20], inst[30:21], 1'b0 };
            
            
            // Default fallback (outputs zero to prevent unwanted latches)
            default: imm_ext = 32'b0;
        endcase
    end

endmodule