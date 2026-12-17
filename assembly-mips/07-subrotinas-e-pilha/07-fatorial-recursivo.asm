.text
main:
        li   $t0, 5             # N = 5 

        move $a0, $t0           # 
        jal  fatorial           # recursiva
        move $t1, $v0           # resultado final em $t1

       
        li   $v0, 10
        syscall


fatorial:
        addi $sp, $sp, -8       # reserva espaco na pilha
        sw   $ra, 4($sp)        # salva endereco de retorno
        sw   $a0, 0($sp)        # salva n

       
        li   $t2, 1
        bgtu $a0, $t2, recursao # n>1
        li   $v0, 1             # retorno = 1
        addi $sp, $sp, 8       
        jr   $ra

recursao:
        addi $a0, $a0, -1       # n - 1
        jal  fatorial           # $v0 = fatorial(n - 1)

        lw   $a0, 0($sp)        # restaura n
        lw   $ra, 4($sp)        # restaura $ra
        addi $sp, $sp, 8        # libera a pilha

        mul  $v0, $a0, $v0      # retorno = n * fatorial(n - 1)
        jr   $ra