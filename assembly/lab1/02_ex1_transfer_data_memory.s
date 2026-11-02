; Program: Transfer 32-bit Number Between Data Memory Locations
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
    LDR R0, =SRC_DATA   ; Address of source in SRAM
    LDR R1, =DST_DATA   ; Address of destination in SRAM
    LDR R2, [R0]        ; Load 32-bit word into R2
    STR R2, [R1]        ; Store 32-bit word into [R1]
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SRC_DATA DCD 0xAABBCCDD ; Source variable
DST_DATA DCD 0x00000000 ; Destination variable
    END
