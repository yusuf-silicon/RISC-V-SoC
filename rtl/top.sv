module top(
    input logic clk, reset,
    output logic [31:0] WriteData, DataAdr,
    output logic MemWrite,
    output logic [31:0] debug_pc
);

// CPU Logic
logic [31:0] PC, Instr, ReadData;
// wire for chacha20
logic chacha_we                  ;
logic [31:0] chacha_a, chacha_wd ;
logic [31:0] chacha_rd           ;
// wire for memory
logic        dmem_we    ; //clk, MemWrite, DataAdr, WriteData, ReadData - Original names
logic [31:0] dmem_a, dmem_wd ;
logic [31:0] dmem_rd    ;

// instantiate processor and memories
riscvsingle rvsingle(clk, reset, PC, Instr, MemWrite, DataAdr, WriteData, ReadData);
imem imem(PC, Instr);

dmem dmem(clk, dmem_we, dmem_a, dmem_wd, dmem_rd);
sc_riscv_if chacha20(clk, reset,  chacha_we, chacha_a, chacha_wd, chacha_rd);

addr_decode addr_decode(
    DataAdr   ,
    WriteData ,
    MemWrite  ,    
    dmem_a    ,
    dmem_wd   ,
    dmem_we   ,    
    chacha_a  ,
    chacha_wd ,
    chacha_we ,    
    dmem_rd   ,    
    chacha_rd ,    
    ReadData   
);

assign debug_pc = PC;

endmodule