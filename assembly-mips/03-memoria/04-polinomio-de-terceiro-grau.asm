.data
a: .word 3
y: .space 4

.text

    # Carrega da memória o a
    lw $t0, a

    # 9a
    li $t1, 9
    mul $t2, $t0, $t1

    # 9a - 5
    addi $t2, $t2, -5

    # (9a - 5)a
    mul $t2, $t2, $t0

    # (9a - 5)a + 7
    addi $t2, $t2, 7

    # ((9a - 5)a + 7)a
    mul $t2, $t2, $t0

    # ((9a - 5)a + 7)a + 15
    addi $t2, $t2, 15

    # Guarda o resultado em y
    sw $t2, y