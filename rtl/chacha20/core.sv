`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.09.2025 15:13:12
// Design Name: 
// Module Name: main
// Project Name:    
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module core #( 
    parameter BLOCK_WIDTH = 512,
    parameter WORD_WIDTH  = 32 ,
    parameter WORD_LENGTH = 16 ,
    parameter NONCE_WIDTH = 96 ,
    parameter ADDR_WIDTH  = 9 
) (
    input  wire                  clock       ,                   //global clock
    input  wire                  reset_n     ,                   //global reset_n

    input  wire                  value_valid ,                   // tells ready to send next input
    input  wire [WORD_WIDTH-1:0] value       ,                   // input - value (512 bits)
    output wire                  value_ready ,                   // tells ready to receive next input

    input  wire                  nonce_valid ,
    input  wire [WORD_WIDTH-1:0] nonce       ,
    output wire                  nonce_ready ,

    output wire                  code_valid  ,                   // tells ready to send next input
    output wire [WORD_WIDTH-1:0] code        ,                   // input - value (512 bits)
    input  wire                  code_ready                      // tells ready to receive next input
) ;

//-----------------------------------------------------------------------------------------------
//   SIGNAL, MEMORY & FSM STATES
//-----------------------------------------------------------------------------------------------

typedef enum logic [1:0] {
    IDLE    ,
    KEY_OPR ,
    VAL_OPR ,
    SEND    
} state ;

state current_state, next_state ;

// ------MEMORY-------
reg  [BLOCK_WIDTH-1:0] valueReg  ;
reg  [BLOCK_WIDTH-1:0] keySetReg ;

// ------SIGNAL-------
reg valueReady         = 0 ; // fsm state - idle
reg keySetReady        = 0 ;
reg valueTaken         = 0 ;
reg keyTaken           = 0 ;
int inValueCount       = 0 ;
int inkeySetCount      = 0 ;

reg keyEncryptionValid = 0 ;  // fsm state - key_opr
reg keyEncryptionSent  = 0 ;
int encryptCountIn     = 0 ;
int encryptCountOut    = 0 ;
reg keyEncrypted       = 0 ;

reg valueEncrypted     = 0 ; // fsm state - val_opr
int xorCount           = 0 ;

reg codeValid          = 0 ; // fsm state - send
reg codeSent           = 0 ;
int outValueCount      = 0 ; 

//-----------------------------------------------------------------------------------------------
//   SUB MODULE & WIRE DRIVE
//-----------------------------------------------------------------------------------------------

wire                  keySetValid ;
wire [WORD_WIDTH-1:0] keySet  ;

key_manager key_manager_entity(
    .clock                (clock             ) ,       
    .reset_n              (reset_n           ) ,       

    .key_set_valid        (keySetValid       ) ,       
    .key_set              (keySet            ) ,       
    .key_set_ready        (keySetReady       ) ,        

    .nonce_valid          (nonce_valid       ) ,
    .nonce                (nonce             ) ,
    .nonce_ready          (nonce_ready       )       
);

wire                  encryptedKeyValid ;
wire [WORD_WIDTH-1:0] encryptedKeySet   ;

quarter_round quarter_round_entity(
    .clock                (clock             ) , 
    .reset_n              (reset_n           ) ,     

    .key_encryption_valid (keyEncryptionValid) ,                            
    .key_set              (keySetReg[31:0]   ) ,     
    
    .encrypted_key_valid  (encryptedKeyValid ) ,                               
    .key                  (encryptedKeySet   )
);

//-----------------------------------------------------------------------------------------------
//   MODULE LOGIC
//-----------------------------------------------------------------------------------------------

always_ff @( posedge clock or negedge reset_n ) begin   // FSM STATE UPDATER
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
            if (valueTaken && keyTaken) begin
                next_state = KEY_OPR ;
            end
        end
        KEY_OPR : begin
            if (keyEncrypted) begin
                next_state = VAL_OPR ;
            end
        end 
        VAL_OPR : begin
            if (valueEncrypted) begin
                next_state = SEND ;
            end
        end 
        SEND : begin
            if (codeSent) begin
                next_state = IDLE ;
            end
        end 
        default: next_state = IDLE ; 
    endcase
end

always_ff @(posedge clock or negedge reset_n ) begin   // OUTPUT LOGIC
    if (!reset_n) begin
        valueReady         <= 0 ; // fsm state - idle
        keySetReady        <= 0 ;
        valueTaken         <= 0 ;
        keyTaken           <= 0 ;
        inValueCount       <= 0 ;
        inkeySetCount      <= 0 ;

        keyEncryptionValid <= 0 ; // fsm state - key_opr
        keyEncryptionSent  <= 0 ;
        keyEncrypted       <= 0 ;
        encryptCountIn     <= 0 ;
        encryptCountOut    <= 0 ;

        valueEncrypted     <= 0 ; // fsm state - val_opr
        xorCount           <= 0 ;

        codeValid          <= 0 ; // fsm state - send
        codeSent           <= 0 ;
        outValueCount      <= 0 ;
    end else begin
        case (current_state)
            IDLE : begin
                codeValid     <= 0 ; // reset previous state values
                codeSent      <= 0 ;
                outValueCount <= 0 ;
                
                valueReady  <= valueTaken ? 0 : 1 ;
                keySetReady <= keyTaken   ? 0 : 1 ;
                if (!valueTaken && value_valid) begin 
                    valueReg   <= {value, valueReg[511:32]}  ;
                    inValueCount <= inValueCount + 1         ;
                    valueTaken <= (inValueCount<=14) ? 0 : 1 ;
                end
                if (!keyTaken && keySetValid) begin
                    keySetReg <= {keySet, keySetReg[511:32]} ;
                    inkeySetCount <= inkeySetCount + 1       ;
                    keyTaken  <= (inkeySetCount<=14) ? 0 : 1 ;
                end
            end KEY_OPR : begin
                valueReady    <= 0 ; // reset previous state values
                keySetReady   <= 0 ;
                valueTaken    <= 0 ;
                keyTaken      <= 0 ;
                inValueCount  <= 0 ;
                inkeySetCount <= 0 ;
                
                keyEncryptionValid <= keyEncryptionSent ? 0 : 1 ;           //Key transmit start
                if (!keyEncryptionSent && keyEncryptionValid) begin         //
                    keySetReg <= {keySetReg[31:0], keySetReg[511:32]}   ;   //
                    encryptCountIn <= encryptCountIn + 1                ;   //
                    keyEncryptionSent <= (encryptCountIn <= 14) ? 0 : 1 ;   //
                end                                                         //end
                
                if (keyEncryptionSent && encryptedKeyValid) begin           //Key receive start
                    keySetReg <= {encryptedKeySet, keySetReg[511:32]} ;     //
                    encryptCountOut <= encryptCountOut + 1            ;     //
                    keyEncrypted <= (encryptCountOut <= 14) ? 0 : 1   ;     //
                end                                                         //end
            end VAL_OPR : begin
                keyEncryptionValid <= 0 ; // reset previous state values
                keyEncryptionSent  <= 0 ;
                keyEncrypted       <= 0 ;
                encryptCountIn     <= 0 ;
                encryptCountOut    <= 0 ;

                if (!valueEncrypted) begin
                    valueReg <= {(valueReg[31:0] ^ keySetReg[31:0]), valueReg[511:32]};
                    keySetReg <= {keySetReg[31:0], keySetReg[511:32]};
                    xorCount <= xorCount + 1 ;
                    valueEncrypted <= (xorCount <= 14) ? 0 : 1   ;
                end
            end SEND : begin
                valueEncrypted <= 0 ; // reset previous state values
                xorCount       <= 0 ;

                codeValid <= 1 ;
                if (codeValid && code_ready) begin
                    valueReg <= {valueReg[31:0], valueReg[511:32]} ;
                    outValueCount <= outValueCount + 1             ;
                    codeSent <= (outValueCount <= 14) ? 0 : 1      ;
                end   
            end
        endcase
    end
end

//-----------------------------------------------------------------------------------------------
//   OUTPUT ASSIGNMENTS
//-----------------------------------------------------------------------------------------------

assign value_ready = valueReady     ;
assign code_valid  = codeValid      ;
assign code        = valueReg[31:0] ;

endmodule