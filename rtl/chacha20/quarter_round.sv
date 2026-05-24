`timescale 1ns / 1ps

module quarter_round #(
    parameter BLOCK_WIDTH = 512,
    parameter WORD_WIDTH  = 32 ,
    parameter WORD_LENGTH = 16 ,
    parameter NONCE_WIDTH = 96 ,
    parameter ADDR_WIDTH  = 9 
) (
    input  wire                  clock                     ,
    input  wire                  reset_n                   ,

    input  wire                  key_encryption_valid      ,        // Engine -> Quarter Round
    input  wire [WORD_WIDTH-1:0] key_set                   ,        // take in key set

    output wire                  encrypted_key_valid       ,        // Quarter Round -> Engine
    output wire [WORD_WIDTH-1:0] key                                // send key set
);

//-----------------------------------------------------------------------------------------------
//   SIGNAL, MEMORY & FSM STATES
//-----------------------------------------------------------------------------------------------

typedef enum logic [3:0] {
    IDLE    ,  
    S_CALC1 ,  
    S_CALC2 ,  
    S_CALC3 ,  
    S_CALC4 ,  
    S_CALC5 ,  
    S_CALC6 ,
    CONTROL ,  
    SEND
} state_t;
state_t current_state, next_state;

// ------MEMORY------
reg [WORD_WIDTH-1:0] keySet [WORD_LENGTH-1:0] ;
reg [WORD_WIDTH-1:0] keyWord                  ;

// ------SIGNAL------

reg keyTaken          = 0 ; // fsm state - idle
int inkeySetCount     = 0 ;

int arrIndex          = 0 ; // fsm state - calc
int round             = 0 ;

reg encryptedKeyValid = 0 ; // fsm state - send 
reg keySent           = 0 ; 
int outkeySetCount    = 0 ;

int i1 [8] = '{0 , 1 , 2 , 3 , 0 , 1 , 2 , 3 } ;
int i2 [8] = '{4 , 5 , 6 , 7 , 5 , 6 , 7 , 4 } ;
int i3 [8] = '{8 , 9 , 10, 11, 10, 11, 8 , 9 } ;
int i4 [8] = '{12, 13, 14, 15, 15, 12, 13, 14} ;

//-----------------------------------------------------------------------------------------------
//   MODULE LOGIC
//-----------------------------------------------------------------------------------------------

always_ff @( posedge clock or negedge reset_n ) begin     // FSM STATE UPDATER
    if (!reset_n) begin
        current_state <= IDLE;
    end else begin
        current_state <= next_state;
    end
end

always_comb begin                                         // NEXT STATE LOGIC
    next_state = current_state;

    case (current_state)
        IDLE: begin
            if (keyTaken) begin
                next_state = S_CALC1;
            end
        end
        S_CALC1: begin
            next_state = S_CALC2;
        end
        S_CALC2: begin
            next_state = S_CALC3;
        end
        S_CALC3: begin
            next_state = S_CALC4;
        end
        S_CALC4: begin
            next_state = S_CALC5;
        end
        S_CALC5: begin
            next_state = S_CALC6;
        end
        S_CALC6: begin
            next_state = (arrIndex == 7) ? CONTROL : S_CALC1 ;
        end
        CONTROL: begin
            next_state = (round == 10) ? SEND : S_CALC1 ;
        end
        SEND: begin
            if (keySent) begin
                next_state = IDLE;
            end
        end
        default : next_state = IDLE ;
    endcase
end

always_ff @( posedge clock or negedge reset_n ) begin    // NEXT STATE LOGIC
    if (!reset_n) begin
        inkeySetCount     <= 0 ; // fsm state - idle
        keyTaken          <= 0 ;

        arrIndex          <= 0 ; // fsm state - calc
        round             <= 0 ; // fsm state - control

        encryptedKeyValid <= 0 ; // fsm state - send
        outkeySetCount    <= 0 ;
        keySent           <= 0 ;
        
    end
    else begin
        case (current_state)
            IDLE : begin
                encryptedKeyValid <= 0 ; // reset previous state values
                outkeySetCount    <= 0 ;
                keySent           <= 0 ;
            
                if (key_encryption_valid) begin
                    keySet[inkeySetCount] <= key_set                               ;
                    inkeySetCount <= (inkeySetCount <= 14) ? inkeySetCount + 1 : 0 ;
                    keyTaken <= (inkeySetCount <= 14) ? 0 : 1                      ;
                end
            end
            S_CALC1 : begin
                keySet[i1[arrIndex]] <= keySet[i1[arrIndex]] + keySet[i2[arrIndex]];
                keySet[i3[arrIndex]] <= keySet[i3[arrIndex]] + keySet[i4[arrIndex]];
            end 
            S_CALC2 : begin
                keySet[i4[arrIndex]] <= keySet[i4[arrIndex]] ^ keySet[i1[arrIndex]];
                keySet[i2[arrIndex]] <= keySet[i2[arrIndex]] ^ keySet[i3[arrIndex]];                
            end 
            S_CALC3 : begin
                keySet[i4[arrIndex]] <= keySet[i4[arrIndex]] <<< 16;
                keySet[i2[arrIndex]] <= keySet[i2[arrIndex]] <<< 12;
            end 
            S_CALC4 : begin
                keySet[i1[arrIndex]] <= keySet[i1[arrIndex]] + keySet[i2[arrIndex]];
                keySet[i3[arrIndex]] <= keySet[i3[arrIndex]] + keySet[i4[arrIndex]];
            end 
            S_CALC5 : begin
                keySet[i4[arrIndex]] <= keySet[i4[arrIndex]] ^ keySet[i1[arrIndex]];
                keySet[i2[arrIndex]] <= keySet[i2[arrIndex]] ^ keySet[i3[arrIndex]];
            end 
            S_CALC6 : begin
                keySet[i4[arrIndex]] <= keySet[i4[arrIndex]] <<< 8;
                keySet[i2[arrIndex]] <= keySet[i2[arrIndex]] <<< 7;
                arrIndex <= arrIndex + 1 ;
            end
            CONTROL : begin
                arrIndex <= 0      ;
                round <= round + 1 ;
            end
            SEND : begin
                inkeySetCount <= 0 ; // reset previous state values
                keyTaken      <= 0 ;
                arrIndex      <= 0 ;
                round         <= 0 ;

                encryptedKeyValid <= (outkeySetCount <= 14) ? 1 : 0 ;
                keyWord <= keySet[0]   ;
                outkeySetCount <= 1    ;
                if (encryptedKeyValid) begin
                    keyWord <= keySet[outkeySetCount] ;
                    outkeySetCount <= (outkeySetCount <= 14) ? outkeySetCount + 1 : 0 ;
                    keySent <= (outkeySetCount <= 14) ? 0 : 1                      ;
                end
            end
        endcase
    end
end

//-----------------------------------------------------------------------------------------------
//   OUTPUT ASSIGNMENTS
//-----------------------------------------------------------------------------------------------

 assign encrypted_key_valid = encryptedKeyValid ;
 assign key = keyWord ;

endmodule