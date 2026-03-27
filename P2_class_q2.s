.data
    arrayA: .word 1, 2, 3, 4, 5
    arrayB: .word 10, 20, 30, 40, 50
    arrayC: .word 0, 0, 0, 0, 0

.text
    lui  x10, 0x10000       # x10 = 0x10000000 (Base of Array A)
    nop
    nop
    addi x11, x10, 20       # x11 = 0x10000014 (Base of Array B)
    addi x12, x10, 40       # x12 = 0x10000028 (Base of Array C)
    
    addi x13, x0, 5         # x13 = Loop counter (5 elements)

loop:
    lw   x14, 0(x10)        # Load A[i]
    lw   x15, 0(x11)        # Load B[i]
    nop
    nop
    add  x16, x14, x15      # Math: C[i] = A[i] + B[i]
    nop
    nop
    sw   x16, 0(x12)        # Store into C[i]

    addi x10, x10, 4        # Increment A pointer
    addi x11, x11, 4        # Increment B pointer
    addi x12, x12, 4        # Increment C pointer
    addi x13, x13, -1       # Decrement loop counter
    nop
    nop
    bne  x13, x0, loop      # Branch if counter != 0

end:
    j end                   # Infinite loop