
.data
string: .asciiz "Gosto muito do meu professor de AOC-I."

.text

    la $t0, string      
    la $t1, string      

loop:
    lb $t2, 0($t0)       # Ler caractere atual

    # Verificar se chegou ao final da string
    beq $t2, $zero, fim

    # Verificar se é espaço
    addi $t3, $zero, 32
    beq $t2, $t3, pular

   
    sb $t2, 0($t1)

  
    addi $t1, $t1, 1

pular:
 
    addi $t0, $t0, 1

    j loop

fim:
 
    sb $zero, 0($t1)

    # Imprimir string 
    addi $v0, $zero, 4
    la $a0, string
    syscall

 
    addi $v0, $zero, 10
    syscall
