
.data
    msg1: .asciiz "Digite o primeiro valor: "
    msg2: .asciiz "Digite o segundo valor: "
    msg3: .asciiz "Digite o terceiro valor: "
    msg4: .asciiz "A media dos valores e: "

.text
main:
    # Ler  valor
    addi $v0, $zero, 4
    la $a0, msg1
    syscall

    addi $v0, $zero, 5
    syscall
    add $s1, $v0, $zero

    # Ler  valor
    addi $v0, $zero, 4
    la $a0, msg2
    syscall

    addi $v0, $zero, 5
    syscall
    add $s2, $v0, $zero

    # Ler  valor
    addi $v0, $zero, 4
    la $a0, msg3
    syscall

    addi $v0, $zero, 5
    syscall
    add $s3, $v0, $zero
	
	move $a0,$s1
	move $a1,$s2
	move $a2,$s3
  
    jal media

 
    add $t5, $v0, $zero

   
    addi $v0, $zero, 4
    la $a0, msg4
    syscall

   
    addi $v0, $zero, 1
    add $a0, $t5, $zero
    syscall

   
    addi $v0, $zero, 10
    syscall



media:
    # Somar os  valores
    add $t0, $a0, $a1
    add $t0, $t0, $a2

    
    addi $t1, $zero, 3
    div $t0, $t1

    
    mflo $v0

   
    jr $ra
