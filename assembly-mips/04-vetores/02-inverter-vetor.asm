
.data
vetor: .word 1, 2, 3, 4, 5

.text

    la $t0, vetor          # Primeiro elemento

    la $t1, vetor
    addi $t1, $t1, 16      # Ultimo elemento (5 * 4 - 4)

    addi $t2, $zero, 2     # Numero de trocas

loop:
    beq $t2, $zero, fim

    # Ler primeiro elemento
    lw $t3, 0($t0)

    # Ler ultimo elemento
    lw $t4, 0($t1)

    # Trocar os elementos
    sw $t4, 0($t0)
    sw $t3, 0($t1)

   
    addi $t0, $t0, 4

   
    addi $t1, $t1, -4

    # -- contador
    addi $t2, $t2, -1

    j loop

fim:
 
    addi $v0, $zero, 10
    syscall
