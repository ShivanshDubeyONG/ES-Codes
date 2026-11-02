; Program: Copy 32-bit Data from Code to Data Memory
    AREA RESET, DATA, READONLY
    EXPORT __Vectors
__Vectors
    DCD 0x10001000      ; Initial Stack Pointer (MSP) for LPC1768
    DCD Reset_Handler   ; Reset Vector
    ALIGN
    AREA mycode, CODE, READONLY
    ENTRY
    EXPORT Reset_Handler
Reset_Handler
    LDR R0, =SRC        ; Load address of source in ROM
    LDR R1, =DST        ; Load address of destination in RAM
    LDR R3, [R0]        ; Read 32-bit data from [R0]
    STR R3, [R1]        ; Store 32-bit data into [R1]
STOP
    B STOP              ; Infinite halt loop
SRC DCD 0x12345678      ; 32-bit source constant in Flash
    AREA mydata, DATA, READWRITE
DST DCD 0               ; 32-bit destination variable in SRAM
    END
