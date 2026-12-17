.text
main:
        li   $t0, 150           # X = 150
        li   $t1, 230           # Y = 230
        li   $t2, 991           # Z = 991
        li   $t3, 0             # R = 0

        
        move $a0, $t0           # n1 = X
        move $a1, $t1           # n2 = Y
        move $a2, $t2           # n3 = Z
        jal  soma3n
        move $t3, $v0           # R = retorno

       
        li   $v0, 10
        syscall


soma3n:
        addi $sp, $sp, -4       # reserva espaco na pilha
        sw   $ra, 0($sp)        

       
        jal  soma               # $v0 = n1 + n2

        move $a0, $a2           # A = n3
        move $a1, $v0           # B = soma(n1, n2)
        jal  soma               # $v0 = n3 + (n1 + n2)

        lw   $ra, 0($sp)        # restaura $ra
        addi $sp, $sp, 4        
        jr   $ra


soma:
        add  $v0, $a0, $a1
        jr   $ra