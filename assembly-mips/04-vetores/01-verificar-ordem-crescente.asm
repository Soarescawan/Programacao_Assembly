
.data
vetor: .word 1, 3, 5, 7, 9, 11, 13, 15, 17, 19

.text

    la $t1, vetor          # Endereço inicial do vetor

    addi $t0, $zero, 1     # Flag = 1 
    addi $t2, $zero, 9     

loop:
    beq $t2, $zero, fim

    lw $t3, 0($t1)         
    lw $t4, 4($t1)        

   
    slt $t5, $t4, $t3

    bne $t5, $zero, desordenado

    # Avançar para próxima posição
    addi $t1, $t1, 4
    addi $t2, $t2, -1

    j loop

desordenado:
    addi $t0, $zero, 0     # Flag = 0

fim:
   
    addi $v0, $zero, 10
    syscall
