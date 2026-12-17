
.data
    resultados: .space 400

    msg1: .asciiz "\nDigite os quilometros viajados: "
    msg2: .asciiz "Digite os litros consumidos: "
    msg3: .asciiz "O consumo foi de km por litro: "

.text

    la $s0, resultados

loop:
    # Solicitar quilometros
    addi $v0, $zero, 4
    la $a0, msg1
    syscall

    # Ler quilometros
    addi $v0, $zero, 5
    syscall
    add $t0, $v0, $zero

    # Verificar se digitou zero
    beq $t0, $zero, fim

   
    addi $v0, $zero, 4
    la $a0, msg2
    syscall

    # Ler litros
    addi $v0, $zero, 5
    syscall
    add $t1, $v0, $zero

    # Calcular km por litro
    div $t0, $t1
    mflo $t2

    # resultado
    addi $v0, $zero, 4
    la $a0, msg3
    syscall

    #  resultado numerico
    addi $v0, $zero, 1
    add $a0, $t2, $zero
    syscall

 
    sw $t2, 0($s0)

   
    addi $s0, $s0, 4

 
    j loop

fim:
    addi $v0, $zero, 10
    syscall
