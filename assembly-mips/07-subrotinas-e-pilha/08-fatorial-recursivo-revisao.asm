.text

main:
    li $t0,5              # N = 5
    move $a0,$t0          # Passa N como argumento

    jal fatorial          # Chama a subrotina

    move $t1,$v0          # Guarda o resultado em $t1

    li $v0,10
    syscall


fatorial:
    beq $a0,$zero,quebra  # Se N == 0, retorna 1

    # Salva os valores na pilha
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    sw $a0,0($sp)

    # Chama fatorial(N-1)
    addi $a0,$a0,-1
    jal fatorial

    # Recupera o N original
    lw $a0,0($sp)

    # Multiplica N * (N-1)!
    mult $a0,$v0
    mflo $v0

    # Recupera o endereço de retorno
    lw $ra,4($sp)

    # Libera os 8 bytes da pilha
    addiu $sp,$sp,8

    jr $ra


quebra:
    li $v0,1              # 0! = 1
    jr $ra