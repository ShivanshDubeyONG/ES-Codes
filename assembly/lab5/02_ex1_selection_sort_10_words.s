; Program: Selection Sort on 10 Words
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
    LDR R0, =SEL_ARRAY
    MOV R2, #0          ; Outer index i = 0
SEL_OUTER
    CMP R2, #9          ; i < N - 1
    BGE SEL_DONE
    ADD R3, R0, R2, LSL #2 ; Pointer to A[i]
    MOV R4, R3          ; Min_Ptr = &A[i]
    LDR R5, [R4]        ; Min_Val = A[i]
    ADD R6, R2, #1      ; Inner index j = i + 1
SEL_INNER
    CMP R6, #10         ; j < N
    BGE DO_SWAP
    ADD R7, R0, R6, LSL #2 ; Pointer to A[j]
    LDR R8, [R7]        ; A[j]
    CMP R8, R5
    BHS SKIP_MIN
    MOV R4, R7          ; New Min_Ptr
    MOV R5, R8          ; New Min_Val
SKIP_MIN
    ADD R6, R6, #1
    B SEL_INNER
DO_SWAP
    ; Swap A[i] and Min_Val
    LDR R8, [R3]
    STR R5, [R3]
    STR R8, [R4]
    ADD R2, R2, #1
    B SEL_OUTER
SEL_DONE
STOP
    B STOP
    AREA mydata, DATA, READWRITE
SEL_ARRAY DCD 0x45, 0x12, 0x89, 0x03, 0x67, 0x23, 0x55, 0x11, 0x90, 0x08
    END
