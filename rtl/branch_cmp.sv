`timescale 1ns / 1ps

module branch_cmp (
    input  logic [31:0] a,       // Data from Register 1 (rs1)
    input  logic [31:0] b,       // Data from Register 2 (rs2)
    input  logic [2:0]  br_type, // funct3 from the instruction
    output logic        br_taken // 1 if branch is taken, 0 if not
);

    always_comb begin
        case (br_type)
            // beq (Branch Equal)
            3'b000: br_taken = (a == b);
            
            // bne (Branch Not Equal)
            3'b001: br_taken = (a != b);
            
            // blt (Branch Less Than - Signed)
            // $signed() casts the bits so the comparator checks the 31st bit for negative numbers
            3'b100: br_taken = ($signed(a) < $signed(b));
            
            // bge (Branch Greater Than or Equal - Signed)
            3'b101: br_taken = ($signed(a) >= $signed(b));
            
            // bltu (Branch Less Than - Unsigned)
            // Compares raw magnitude without treating the 31st bit as a sign bit
            3'b110: br_taken = (a < b);
            
            // bgeu (Branch Greater Than or Equal - Unsigned)
            3'b111: br_taken = (a >= b);
            
            // Default fallback
            default: br_taken = 1'b0;
        endcase
    end

endmodule