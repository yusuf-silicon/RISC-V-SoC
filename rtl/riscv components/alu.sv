module alu (
    input  logic [31:0] SrcA,
    input  logic [31:0] SrcB,
    input  logic [2:0]  ALUControl,
    output logic [31:0] ALUResult,
    output logic        Zero
);

logic [31:0] result;

always_comb begin
    case (ALUControl)
        3'b000: result = SrcA + SrcB;                                     // ADD
        3'b001: result = SrcA - SrcB;                                     // SUB
        3'b010: result = SrcA & SrcB;                                     // AND
        3'b011: result = SrcA | SrcB;                                     // OR
        3'b101: result = ($signed(SrcA) < $signed(SrcB)) ? 32'd1 : 32'd0; // SLT
        default: result = 32'b0;
    endcase
end

assign ALUResult = result;
assign Zero      = (result == 32'b0);

endmodule