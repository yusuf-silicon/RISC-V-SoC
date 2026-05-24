module sc_riscv_if(
    input logic clk, reset, we,
    input logic [31:0] a, wd,
    output logic [31:0] rd
);

//-----------------------------------------------------------------------------------------------
//   SIGNAL, MEMORY & FSM STATES
//-----------------------------------------------------------------------------------------------

localparam START_ADDRESS  = 32'h004C ; //  1 word
localparam STATUS_ADDRESS = 32'h0050 ; //  1 word
localparam OUTPUT_ADDRESS = 32'h0054 ; // 16 words

typedef enum logic [1:0] {  
    IDLE ,
    INPUT ,
    FLAG 
} state;
state current_state, next_state ;

logic [31:0] input_val  [18:0] ;
logic [31:0] output_val [15:0] ;
logic [31:0] index             ;

logic        status_flag = 0   ;
logic        busy        = 0   ;

logic        valueValid = 0 ;
logic [31:0] value      = 0 ;
logic        nonceValid = 0 ;
logic [31:0] nonce      = 0 ;
logic        codeReady  = 0 ;

logic valueSent = 0 ;
logic nonceSent = 0 ;

integer valueCount = 0  ;
integer nonceCount = 0  ;
const integer nonceBuf   = 16 ;

integer codeCount = 0 ;
logic   codeTaken = 0 ;
//-----------------------------------------------------------------------------------------------
//   SUB MODULE & WIRE DRIVE
//-----------------------------------------------------------------------------------------------
logic        valueReady ;
logic        nonceReady ;
logic        codeValid  ;
logic [31:0] codeWire   ;

chacha20_top entity (
    .clock       (clk        ) ,
    .reset_n     (reset_n    ) ,
    .value_valid (valueValid ) ,
    .value       (value      ) ,
    .value_ready (valueReady ) ,
    .nonce_valid (nonceValid ) ,
    .nonce       (nonce      ) ,
    .nonce_ready (nonceReady ) ,
    .code_valid  (codeValid  ) ,
    .code        (codeWire   ) ,
    .code_ready  (codeReady  )  
);

//-----------------------------------------------------------------------------------------------
//   MODULE LOGIC
//-----------------------------------------------------------------------------------------------

assign reset_n = !reset                                  ;
assign index = a >> 2                     ;
assign start_pulse = we && (a == START_ADDRESS) && wd[0] ;

always_ff @( posedge clk or negedge reset_n ) begin     // FSM STATE UPDATER
    if (!reset_n) begin
        current_state <= IDLE ;
    end else begin
        current_state <= next_state ;
    end 
end

always_comb begin                                       // NEXT STATE LOGIC
    next_state = current_state ;
    case (current_state)
        IDLE : begin
            if (start_pulse) begin
                next_state = INPUT ;
            end
        end
        INPUT : begin
            if (codeTaken) begin
                next_state = FLAG ;
            end
        end 
        FLAG : begin
            if (!busy) begin
                next_state = IDLE ;
            end
        end 
        default: next_state = IDLE ; 
    endcase
end

always_ff @( posedge clk or negedge reset_n ) begin   // OUTPUT LOGIC
    if (!reset_n) begin  
        busy        <= 0 ;
        status_flag <= 0 ;

        valueValid <= 0 ;         
        valueSent  <= 0 ;
        valueCount <= 0 ;
        
        nonceValid <= 0 ;         
        nonceCount <= 0 ;
        nonceSent  <= 0 ;
        
        codeReady  <= 0 ;  
        codeCount  <= 0 ;
        codeTaken  <= 0 ;     
    end
    else begin

        case (current_state)
            IDLE : begin
                if (we) begin
                    status_flag <= 0 ;
                    busy        <= 1 ;
                    if (a < START_ADDRESS) begin 
                        input_val[index] <= wd ;
                    end
                end
            end
            INPUT : begin
                valueValid <= (valueSent) ? 0 : 1         ;         //preset
                nonceValid <= (nonceSent) ? 0 : 1         ;         //   
                value <= input_val[valueCount]            ;         //   
                nonce <= input_val[nonceCount + nonceBuf] ;         //end   
                
                if (valueReady && !valueSent) begin                 //req start   
                    value <= input_val[valueCount]            ;     //   
                    valueCount <= valueCount + 1              ;     //   
                    valueSent <= (valueCount <= 14) ? 0 : 1   ;     //   
                end                                                 //   
                if (nonceReady && !nonceSent) begin                 //   
                    nonce <= input_val[nonceCount + nonceBuf] ;     //   
                    nonceCount <= nonceCount + 1              ;     //   
                    nonceSent <= (nonceCount <= 1) ? 0 : 1    ;     //   
                end                                                 //end
                
                codeReady <= (valueSent && nonceSent) ? 1 : 0 ;     //resp start
                output_val[codeCount] <= codeWire             ;     //   
                if (codeReady && codeValid) begin                   //   
                    output_val[codeCount] <= codeWire      ;        //   
                    codeCount <= codeCount + 1             ;        //   
                    codeTaken <= (codeCount <= 14) ? 0 : 1 ;        //end
                end
            end 
            FLAG : begin
                valueValid <= 0 ;
                nonceValid <= 0 ;
                codeReady  <= 0 ;
                valueSent  <= 0 ;
                valueCount <= 0 ;
                nonceSent  <= 0 ;
                nonceCount <= 0 ;
                codeTaken  <= 0 ;
                codeCount  <= 0 ;
                
                status_flag <= 1 ;
                busy        <= 0 ;
            end  
        endcase 
    end
end

always_comb begin
    if (a < START_ADDRESS) 
        rd = input_val[index];

    else if (a == STATUS_ADDRESS) 
        rd = {31'b0, status_flag};

    else 
        rd = output_val[((a - OUTPUT_ADDRESS)>>2)];
end

endmodule