`timescale 1ns / 1ps

module key_manager #(
    parameter BLOCK_WIDTH = 512  ,  // global
    parameter WORD_WIDTH  = 32   ,
    parameter WORD_LENGTH = 16   ,
    parameter NONCE_WIDTH = 96   ,
    parameter ADDR_WIDTH  = 9    ,

    parameter CONST_COUNT = 4    ,  // internal
    parameter KEYS_COUNT  = 8000 
) (
    input  wire                  clock         ,       
    input  wire                  reset_n       ,       
            
    input  wire                  nonce_valid   , // Core -> Engine -> KeyManager
    input  wire [WORD_WIDTH-1:0] nonce         , // Take in nonce 
    output wire                  nonce_ready   ,

    output wire                  key_set_valid , // KeyManager -> Engine   
    output wire [WORD_WIDTH-1:0] key_set       , // Send Key
    input  wire                  key_set_ready                     
) ;

//-----------------------------------------------------------------------------------------------
//   CONSTANTS & INITIALS
//-----------------------------------------------------------------------------------------------

reg [WORD_WIDTH-1:0] constants [CONST_COUNT-1:0] ;      // Stores Constants
reg [WORD_WIDTH-1:0] keys      [KEYS_COUNT-1:0]  ;      // Stores Keys

initial begin
    $readmemh("C:/Users/Yusuf/Documents/Production/VLSI/Projects/ChaCha20 Core/data/constants.txt",constants) ;
    $readmemh("C:/Users/Yusuf/Documents/Production/VLSI/Projects/ChaCha20 Core/data/keys.txt"     ,keys     ) ;
end

//-----------------------------------------------------------------------------------------------
//   SIGNAL, MEMORY & FSM STATES
//-----------------------------------------------------------------------------------------------

typedef enum logic [1:0]{  
    NONCE   ,
    KEY     ,
    COUNTER ,
    SEND    
} state ;
state next_state, current_state ;

// ------MEMORY------
reg [WORD_WIDTH-1:0] keySetReg [WORD_LENGTH-1:0] ;
reg [WORD_WIDTH-1:0] keyWordReg ;

// ------SIGNAL------
reg loadConst    = 1 ;  // preset constant 
int constCount   = 0 ;

reg keyTaken     = 0 ;  // fsm state - key
int keyCount     = 0 ;

reg counterTaken = 0 ;  // fsm state - counter
int counterVal   = 0 ;

reg nonceReady   = 0 ;  // fsm state - nonce
reg nonceTaken   = 0 ;
int nonceCount   = 0 ;

reg keySetValid  = 0 ;  // fsm state - send
reg keySetSent   = 0 ;
int keySetCount  = 0 ; 


//-----------------------------------------------------------------------------------------------
//   MODULE LOGIC
//-----------------------------------------------------------------------------------------------

always_ff @( posedge clock or negedge reset_n ) begin   // FSM STATE UPDATER
    if (!reset_n) begin
        current_state <= KEY ;
    end else begin
        current_state <= next_state ;
    end 
end

always_comb begin                                       // NEXT STATE LOGIC
    next_state = current_state ;
    case (current_state)
        KEY : begin
            if (nonce_valid && !nonceTaken) begin
                next_state = NONCE ;
            end else if (keyTaken) begin
                next_state = COUNTER ;
            end
        end 
        COUNTER : begin
            if (keyTaken && counterTaken && nonceTaken) begin
                next_state = SEND ;
            end else if (nonce_valid && !nonceTaken) begin
                next_state = NONCE ;
            end else if (counterTaken) begin
                next_state = NONCE ;
            end
        end 
        NONCE : begin
            if (nonceTaken) begin
                next_state = KEY ;
            end
        end
        SEND : begin
            if (keySetSent) begin
                next_state = KEY ;
            end
        end 
        default: next_state = KEY ; 
    endcase
end

always_ff @(posedge clock or negedge reset_n) begin     // NEXT STATE LOGIC
    if (!reset_n) begin
        loadConst    <= 1 ; // loading constants into key
        constCount   <= 0 ;

        keyCount     <= 0 ; // fsm state - key
        keyTaken     <= 0 ;

        counterVal   <= 0 ; // fsm state - counter
        counterTaken <= 0 ;

        nonceReady   <= 0 ; // fsm state - nonce
        nonceCount   <= 0 ;
        nonceTaken   <= 0 ;

        keySetValid  <= 0 ; // fsm state - send
        keySetCount  <= 0 ;
        keySetSent   <= 0 ;

    end else if (loadConst) begin
        keySetReg [15-constCount] <= constants[constCount] ;
        constCount <= (constCount<=3) ? constCount + 1 : 0 ;
        loadConst  <= (constCount<=3) ? 1 : 0              ;
    
    end else begin
        case (current_state)
            KEY : begin
                keySetValid <= 0 ; // reset previous state values
                keySetCount <= 0 ;
                keySetSent  <= 0 ;
                if (!keyTaken) begin                    
                    keySetReg[11-keyCount] <= keys[$urandom % KEYS_COUNT] ;
                    keyCount <= (keyCount <= 6) ? keyCount + 1 : 0        ;
                    keyTaken <= (keyCount <= 6) ? 0 : 1                   ;
                end

            end COUNTER : begin
                if (!counterTaken) begin
                    keySetReg[3] <= counterVal                                      ;
                    counterVal <= (counterVal == 32'hffffffff) ? 0 : counterVal + 1 ;
                    counterTaken <= 1                                               ;
                end

            end NONCE : begin
                if (!nonceTaken) begin
                    nonceReady <= (nonceCount <= 1) ? 1 : 0 ;
                    if (nonceReady && nonce_valid) begin 
                        keySetReg[2-nonceCount] <= nonce                     ;
                        nonceCount <= (nonceCount <= 1) ? nonceCount + 1 : 0 ;
                        nonceTaken <= (nonceCount <= 1) ? 0 : 1              ;
                    end
                end

            end SEND : begin
                keyTaken     <= 0 ; // reset previous state values ;
                keyCount     <= 0 ;
                counterTaken <= 0 ;
                counterVal   <= 0 ;
                nonceReady   <= 0 ;
                nonceTaken   <= 0 ;
                nonceCount   <= 0 ;

                keySetValid <= (keySetCount <= 14) ? 1 : 0 ;
                keyWordReg  <= keySetReg[0]                ;
                keySetCount <= 1                           ;
                if (keySetValid && key_set_ready) begin
                    keyWordReg <= keySetReg[keySetCount]                     ;
                    keySetCount <= (keySetCount <= 14) ? keySetCount + 1 : 0 ;
                    keySetSent <= (keySetCount <= 14) ? 0 : 1                ;
                end
            end
        endcase
    end
end

//-----------------------------------------------------------------------------------------------
//   OUTPUT ASSIGNMENTS
//-----------------------------------------------------------------------------------------------

assign key_set_valid = keySetValid ;
assign key_set = keyWordReg        ;
assign nonce_ready = nonceReady    ;

endmodule
