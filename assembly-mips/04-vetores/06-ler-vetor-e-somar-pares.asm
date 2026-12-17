.data
entrada: .space 400
soma: .space 32
string:  .asciiz "Insira o Numero Desejado para tamanho: "
string1: .asciiz "Digite os numeros para o vetor: "


.text
main:
    la $a0,string
    li $v0,4
    syscall
    li $v0,5
    syscall
    move $s0,$v0

    la $a0,entrada
    move $a1,$s0
    jal ler_numeros
    
    la $a1,entrada
     move $a2,$s0
    jal soma_pares
    
    la $t0,soma
    lw $a0,0($t0)
    li $v0,1
    syscall


    li $v0,10
    syscall
    
soma_pares:
move $t0,$a1
move $t3,$a2
   li $s1,0
lw $t1,0($t0)

loop1:beq $t3,$zero,fim2
andi $t2,$t1,1
beq $t2,$zero,par
addi $t0,$t0,4
lw $t1,0($t0)
addi $t3,$t3,-1
j loop1

par:
add $s1,$s1,$t1
la $s2,soma

sw $s1,0($s2)
addi $t0,$t0,4
lw $t1,0($t0)
addi $t3,$t3,-1
j loop1

fim2: jr $ra



ler_numeros:
    move $t0,$a0
 
loop:
    beq $a1,$zero,fim
    la $a0,string1
    li $v0,4
    syscall
    li $v0,5
    syscall
    sw $v0,0($t0)
    addi $t0,$t0,4
    addi $a1,$a1,-1
    j loop
fim:
    jr $ra