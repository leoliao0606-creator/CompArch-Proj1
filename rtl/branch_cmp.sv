module branch_cmp (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [2:0]  funct3,
    output logic        taken
);

    assign taken = 1'b0;

endmodule
