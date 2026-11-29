`timescale 1ns / 1ps

package rv32i_pkg;

    // ==========================================
    // RISC-V RV32I Base Instruction Opcodes (Bits 6:0)
    // ==========================================

    // Leo's Instructions
    localparam logic [6:0] OP_R_TYPE = 7'b0110011; // add, sub, sll, etc.
    localparam logic [6:0] OP_IMM    = 7'b0010011; // addi, slti, etc.
    localparam logic [6:0] OP_LUI    = 7'b0110111; // lui
    localparam logic [6:0] OP_AUIPC  = 7'b0010111; // auipc

    // Florence's Instructions (Memory / Branch / Jump)
    localparam logic [6:0] OP_LOAD   = 7'b0000011; // lb, lh, lw, lbu, lhu
    localparam logic [6:0] OP_STORE  = 7'b0100011; // sb, sh, sw
    localparam logic [6:0] OP_BRANCH = 7'b1100011; // beq, bne, blt, bge, bltu, bgeu
    localparam logic [6:0] OP_JAL    = 7'b1101111; // jal
    localparam logic [6:0] OP_JALR   = 7'b1100111; // jalr
    localparam logic [6:0] OP_FENCE  = 7'b0001111; // fence

    // Excluded Instructions 
    localparam logic [6:0] OP_SYSTEM = 7'b1110011; // ecall, ebreak, csr*

endpackage