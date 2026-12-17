.data
a: .word 3
b: .word 5
y: .space 4

.text

    # Carrega a e b da memória
    lw $t0, a
    lw $t1, b

    # 32ab
    mul $t2, $t0, $t1
    li $t3, 32
    mul $t2, $t2, $t3

    # -3a
    li $t3, 3
    mul $t4, $t0, $t3
    sub $t2, $t2, $t4

    # +7b
    li $t3, 7
    mul $t4, $t1, $t3
    add $t2, $t2, $t4

    # -13
    addi $t2, $t2, -13

    # Guarda y na memória
    sw $t2, y