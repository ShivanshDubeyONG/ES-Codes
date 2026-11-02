; Program: Block Transfer Using Pre-Indexing Mode with Writeback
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
    LDR R0, =SRC_BLOCK - 4   ; Offset pointer by -4
    LDR R1, =DST_BLOCK - 4   ; Offset pointer by -4
    MOV R2, #10              ; Count
PRE_INDEX_LOOP
    LDR R3, [R0, #4]!        ; R0 += 4, then load from [R0]
    STR R3, [R1, #4]!        ; R1 += 4, then store to [R1]
    SUBS R2, R2, #1
    BNE PRE_INDEX_LOOP
STOP
    B STOP
SRC_BLOCK DCD 0x11111111, 0x22222222, 0x33333333, 0x44444444, 0x55555555
          DCD 0x66666666, 0x77777777, 0x88888888, 0x99999999, 0xAAAAAAAA
    AREA mydata, DATA, READWRITE
DST_BLOCK SPACE 40
    END
