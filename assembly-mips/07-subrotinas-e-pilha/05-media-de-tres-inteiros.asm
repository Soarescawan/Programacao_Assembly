.data
msg1:   .asciiz "Digite o primeiro valor: "
msg2:   .asciiz "Digite o segundo valor: "
msg3:   .asciiz "Digite o terceiro valor: "
msgres: .asciiz "Media: "

.text
main:
        # Leitura do primeiro valor
        li   $v0, 4
        la   $a0, msg1
        syscall
        li   $v0, 5
        syscall
        move $s0, $v0          # $s0 = valor 1

        # Leitura do segundo valor
        li   $v0, 4
        la   $a0, msg2
        syscall
        li   $v0, 5
        syscall
        move $s1, $v0          # $s1 = valor 2

        # Leitura do terceiro valor
        li   $v0, 4
        la   $a0, msg3
        syscall
        li   $v0, 5
        syscall
        move $s2, $v0          

        # 
        move $a0, $s0
        move $a1, $s1
        move $a2, $s2
        jal  media             # chama a subrotina

        #  $t5
        move $t5, $v0

        #  resultado
        li   $v0, 4
        la   $a0, msgres
        syscall
        li   $v0, 1
        move $a0, $t5
        syscall

       
        li   $v0, 10
        syscall

media:
        add  $t0, $a0, $a1     # t0 = a0 + a1
        add  $t0, $t0, $a2     # t0 = a0 + a1 + a2
        li   $t1, 3
        div  $t0, $t1          # quociente
        mflo $v0               # retorno em $v0
        jr   $ra