module addr_decode(
    input  logic [31:0] a, wd,
    input  logic        we,

    // from CPU → to memory / chacha
    output logic [31:0] dmem_a, dmem_wd,
    output logic        dmem_we,

    output logic [31:0] chacha_a, chacha_wd,
    output logic        chacha_we,

    // read data from slaves
    input  logic [31:0] dmem_rd,
    input  logic [31:0] chacha_rd,

    // back to CPU
    output logic [31:0] rd
);

localparam BASE = 32'h1000;

logic is_chacha;

assign is_chacha = (a >= BASE);

always_comb begin
    // -----------------------------
    // DEFAULTS (CRITICAL)
    // -----------------------------
    dmem_a     = 32'b0;
    dmem_wd    = 32'b0;
    dmem_we    = 1'b0;

    chacha_a   = 32'b0;
    chacha_wd  = 32'b0;
    chacha_we  = 1'b0;

    rd         = 32'b0;

    // -----------------------------
    // ADDRESS DECODE
    // -----------------------------
    if (!is_chacha) begin
        // DMEM PATH
        dmem_a  = a;
        dmem_wd = wd;
        dmem_we = we;

        rd = dmem_rd;
    end else begin
        // CHACHA PATH
        chacha_a  = a - BASE;   // LOCAL ADDRESSING (IMPORTANT)
        chacha_wd = wd;
        chacha_we = we;

        rd = chacha_rd;
    end
end

endmodule