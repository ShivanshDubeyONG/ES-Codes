; Program: Linear Search in Array of 10 Words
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
    LDR R0, =SEARCH_LIST
    LDR R1, =0x00000055 ; Search key
    MOV R2, #10         ; Array size
    MOV R3, #0          ; Index counter
SEARCH_LOOP
    CMP R2, #0
    BEQ NOT_FOUND
    LDR R4, [R0], #4
    CMP R4, R1
    BEQ FOUND
    ADD R3, R3, #1      ; Increment index
    SUBS R2, R2, #1
    B SEARCH_LOOP
NOT_FOUND
    MOV R3, #0xFFFFFFFF ; Return -1 if not found
FOUND
    LDR R5, =FOUND_INDEX
    STR R3, [R5]
STOP
    B STOP
SEARCH_LIST DCD 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88, 0x99, 0xAA
    AREA mydata, DATA, READWRITE
FOUND_INDEX DCD 0
    END
