
.data
string: .asciiz "meu professor é muito bom"

.text

    la $t0, string        

    addi $t1, $zero, 1      

loop:
    lb $t2, 0($t0)         

    # Verificar fim da string
    beq $t2, $zero, fim

    # Verificar se é espaço (ASCII 32)
    addi $t3, $zero, 32
    beq $t2, $t3, espaco

    # Verificar se é início de palavra
    beq $t1, $zero, proximo

    # Transformar minúscula em maiúscula
    addi $t2, $t2, -32
    sb $t2, 0($t0)

   
    addi $t1, $zero, 0

    j proximo

espaco:
  
    addi $t1, $zero, 1

proximo:
    addi $t0, $t0, 1
    j loop

fim:
   
    addi $v0, $zero, 4
    la $a0, string
    syscall

    
    addi $v0, $zero, 10
    syscall
