// PART B: CONTROL SIGNALS

rv32i_pkg::OP_LOAD: begin
    alu_src_a = 1'b0;    // RS1
    alu_src_b = 1'b1;    // IMM
    alu_op    = 4'b0000; // ADD (to calculate memory address)
    rf_we     = 1'b1;    // Yes, write loaded data back to rd
    wb_sel    = 2'b01;   // MEM (select dmem_data_out for write-back)
    mem_we    = 1'b0;    // No, do not write to memory
    pc_sel    = 3'b000;  // PC4
    imm_src   = 3'b000;  // I-type immediate
end

rv32i_pkg::OP_STORE: begin
    alu_src_a = 1'b0;    // RS1
    alu_src_b = 1'b1;    // IMM
    alu_op    = 4'b0000; // ADD (to calculate memory address)
    rf_we     = 1'b0;    // No, do not write to register file
    wb_sel    = 2'b00;   // X (Don't care)
    mem_we    = 1'b1;    // Yes, write data to memory
    pc_sel    = 3'b000;  // PC4
    imm_src   = 3'b001;  // S-type immediate
end

rv32i_pkg::OP_BRANCH: begin
    alu_src_a = 1'b0;    // RS1
    alu_src_b = 1'b0;    // RS2
    alu_op    = 4'b0000; // X (ALU isn't strictly used for branching, cmp handles it)
    rf_we     = 1'b0;    // No register write
    wb_sel    = 2'b00;   // X (Don't care)
    mem_we    = 1'b0;    // No memory write
    pc_sel    = 3'b001;  // BRANCH (Checks br_taken)
    imm_src   = 3'b010;  // B-type immediate
end

rv32i_pkg::OP_JAL: begin
    alu_src_a = 1'b0;    // X (Don't care)
    alu_src_b = 1'b0;    // X (Don't care)
    alu_op    = 4'b0000; // X (Don't care)
    rf_we     = 1'b1;    // Yes, save return address to rd
    wb_sel    = 2'b10;   // PC4 (return address is PC + 4)
    mem_we    = 1'b0;    // No memory write
    pc_sel    = 3'b010;  // JAL
    imm_src   = 3'b100;  // J-type immediate
end

rv32i_pkg::OP_JALR: begin
    alu_src_a = 1'b0;    // RS1
    alu_src_b = 1'b1;    // IMM
    alu_op    = 4'b0000; // ADD (calculates jump target: rs1 + imm)
    rf_we     = 1'b1;    // Yes, save return address to rd
    wb_sel    = 2'b10;   // PC4 (return address is PC + 4)
    mem_we    = 1'b0;    // No memory write
    pc_sel    = 3'b011;  // JALR
    imm_src   = 3'b000;  // I-type immediate
end

rv32i_pkg::OP_FENCE: begin
    alu_src_a = 1'b0;    // X
    alu_src_b = 1'b0;    // X
    alu_op    = 4'b0000; // X
    rf_we     = 1'b0;    // No register write
    wb_sel    = 2'b00;   // X
    mem_we    = 1'b0;    // No memory write
    pc_sel    = 3'b000;  // PC4
    imm_src   = 3'b000;  // X
end