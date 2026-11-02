; Program: Count Even, Odd, and Greater Than 10
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000
    DCD Reset_Handler
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =NUM_ARRAY
    MOV R1, #0          ; Even counter
    MOV R2, #0          ; Odd counter
    MOV R3, #0          ; Greater than 10 counter
    MOV R4, #10         ; Array size
EVAL_LOOP
    LDR R5, [R0], #4    ; Load element
    ; Check Even / Odd
    TST R5, #0x01
    BNE COUNT_ODD
    ADD R1, R1, #1
    B CHECK_GT10
COUNT_ODD
    ADD R2, R2, #1
CHECK_GT10
    CMP R5, #10
    BLS NEXT_ITEM
    ADD R3, R3, #1
NEXT_ITEM
    SUBS R4, R4, #1
    BNE EVAL_LOOP
    ; Store results in memory
    LDR R6, =RESULTS
    STR R1, [R6]        ; Store Even count
    STR R2, [R6, #4]    ; Store Odd count
    STR R3, [R6, #8]    ; Store Greater than 10 count
STOP
    B STOP
NUM_ARRAY DCD 4, 15, 2, 8, 23, 10, 11, 6, 42, 9
    AREA mydata, DATA, READWRITE
RESULTS DCD 0, 0, 0     ; Even, Odd, Greater_10
    END
