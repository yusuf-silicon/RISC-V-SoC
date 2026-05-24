/*module tb_sc_riscv_if;

logic clk;
logic reset;
logic we;
logic [31:0] a, wd;
logic [31:0] rd;

sc_riscv_if dut (
    .clk(clk),
    .reset(reset),
    .we(we),
    .a(a),
    .wd(wd),
    .rd(rd)
);

// clock
always #5 clk = ~clk;

// simple write task
task write(input [31:0] addr, input [31:0] data);
begin
    @(posedge clk);
    we <= 1;
    a  <= addr;
    wd <= data;
    @(posedge clk);
    we <= 0;
end
endtask

initial begin
    clk = 0;
    reset = 1;
    we = 0;
    a = 0;
    wd = 0;

    // reset
    #20;
    reset = 0;

    // ----------------------------
    // 1. Write input data
    // ----------------------------
    $display("Writing input data...");

    for (int i = 0; i < 20; i++) begin
        write(32'h1000 + i*4, i);
    end

    // ----------------------------
    // 2. Trigger START
    // ----------------------------
    $display("Trigger START...");
    write(32'h104C, 1);

    // ----------------------------
    // 3. Wait for status_flag
    // ----------------------------
    repeat (200) @(posedge clk);

    $display("Checking status...");
    @(posedge clk);
    a = 32'h1050;  // STATUS
    #1;

    if (rd[0] == 1)
        $display("PASS: status_flag is set");
    else
        $display("FAIL: status_flag not set");

    // ----------------------------
    // 4. Read output
    // ----------------------------
    $display("Reading output...");
    for (int i = 0; i < 16; i++) begin
        @(posedge clk);
        a = 32'h1054 + i*4;
        #1;
        $display("output[%0d] = %h", i, rd);
    end

    $stop;
end

endmodule
*/

module tb_sc_riscv_if;

logic clk;
logic reset;
logic we;
logic [31:0] a, wd;
logic [31:0] rd;

int total_txn = 0;
int pass_txn  = 0;

logic [31:0] output_capture [15:0];

sc_riscv_if dut (
    .clk(clk),
    .reset(reset),
    .we(we),
    .a(a),
    .wd(wd),
    .rd(rd)
);

// Clock
always #5 clk = ~clk;

// -----------------------------
// WRITE TASK
// -----------------------------
task write(input [31:0] addr, input [31:0] data);
begin
    @(posedge clk);
    we <= 1;
    a  <= addr;
    wd <= data;

    @(posedge clk);
    we <= 0;
end
endtask

// -----------------------------
// READ TASK
// -----------------------------
task read(input [31:0] addr);
begin
    @(posedge clk);
    a <= addr;
    we <= 0;
    #1;
end
endtask

// -----------------------------
// WAIT FOR DONE
// -----------------------------
task wait_done();
begin
    while (1) begin
        read(32'h1050); // STATUS
        if (rd[0] == 1)
            break;
    end
end
endtask

// -----------------------------
// SIMPLE CHECK FUNCTION
// -----------------------------
function bit check_output_valid();
    bit all_zero = 1;
    for (int i = 0; i < 16; i++) begin
        if (output_capture[i] !== 32'h0)
            all_zero = 0;
    end
    return !all_zero;
endfunction

// -----------------------------
// TEST
// -----------------------------
initial begin
    clk = 0;
    reset = 1;
    we = 0;
    a = 0;
    wd = 0;

    #20;
    reset = 0;

    for (int txn = 0; txn < 10; txn++) begin

        total_txn++;

        $display("\n=== TRANSACTION %0d ===", txn);

        // -----------------------------
        // 1. WRITE INPUT
        // -----------------------------
        for (int i = 0; i < 20; i++) begin
            write(32'h1000 + i*4, i + txn*100);
        end

        // -----------------------------
        // 2. START
        // -----------------------------
        write(32'h104C, 1);

        // -----------------------------
        // 3. WAIT DONE
        // -----------------------------
        wait_done();

        // -----------------------------
        // 4. READ OUTPUT
        // -----------------------------
        for (int i = 0; i < 16; i++) begin
            read(32'h1054 + i*4);
            output_capture[i] = rd;
        end

        // -----------------------------
        // 5. SCOREBOARD CHECK
        // -----------------------------
        if (check_output_valid()) begin
            pass_txn++;
            $display("Transaction %0d PASSED", txn);
        end else begin
            $display("Transaction %0d FAILED", txn);
        end

        repeat (10) @(posedge clk);
    end

    // -----------------------------
    // FINAL REPORT
    // -----------------------------
    $display("\n==================================");
    $display("TOTAL TRANSACTIONS = %0d", total_txn);
    $display("PASSED             = %0d", pass_txn);
    $display("FAILED             = %0d", total_txn - pass_txn);
    $display("==================================");

    $stop;
end

endmodule