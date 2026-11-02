; Program: Overlapping Block Transfer (Backward Copy)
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
    ; Transfer 10 words from SRC_DATA to DST_DATA (overlapping by 8 words)
    LDR R0, =SRC_DATA + (9 * 4)     ; Point to last element of source
    LDR R1, =SRC_DATA + 8 + (9 * 4)   ; Point to last element of dest
    MOV R2, #10                     ; Count = 10
BACKWARD_LOOP
    LDR R3, [R0], #-4               ; Read word and decrement pointer by 4
    STR R3, [R1], #-4               ; Store word and decrement pointer by 4
    SUBS R2, R2, #1                 ; Decrement counter
    BNE BACKWARD_LOOP
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SRC_DATA DCD 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88, 0x99, 0xAA
EXTRA    SPACE 8                    ; Extra space for shifted overlapping block
    END
