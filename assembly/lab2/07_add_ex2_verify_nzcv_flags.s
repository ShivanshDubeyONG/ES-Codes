; Program: Verification of N, Z, C, V Flags in xPSR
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
    ; 1. Generate Zero Flag (Z = 1)
    MOV R0, #5
    MOV R1, #5
    SUBS R2, R0, R1     ; R2 = 0 -> Z=1, C=1, N=0, V=0
    ; 2. Generate Negative Flag (N = 1)
    MOV R0, #3
    MOV R1, #7
    SUBS R2, R0, R1     ; R2 = -4 (0xFFFFFFFC) -> N=1, Z=0, C=0, V=0
    ; 3. Generate Carry Flag (C = 1)
    LDR R0, =0xFFFFFFFF
    MOV R1, #1
    ADDS R2, R0, R1     ; R2 = 0x00000000 -> C=1, Z=1, N=0, V=0
    ; 4. Generate Overflow Flag (V = 1)
    LDR R0, =0x7FFFFFFF ; Maximum signed 32-bit positive integer
    MOV R1, #1
    ADDS R2, R0, R1     ; R2 = 0x80000000 -> V=1, N=1, Z=0, C=0
STOP
    B STOP
    END
