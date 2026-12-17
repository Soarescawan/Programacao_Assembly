.data 
entrada: .space 100
msg: .asciiz "Digite a string: "

.text

main:

la $t0,entrada
la $t1,msg

li $v0,4
move $a0,$t1
syscall

li $v0,8
move $a0,$t0
li $a1,100
syscall

la $t2,entrada
li $t4,65
li $t5,91

loop: lb $t3,0($t2)
	beq $t3,$zero,fim
	blt $t3,$t4,minuscula
	
	blt $t3,$t5,troca_maiuscula
	

minuscula:
li $s1,97
li $s2,123

blt $t3,$s1,proximo
blt $t3,$s2,troca_minuscula
j proximo
	
troca_maiuscula:
addi $t3,$t3,32
j armazena

troca_minuscula:
addi $t3,$t3,-32
j armazena

armazena:
sb $t3,0($t2)
j proximo
	
	
proximo:
addi $t2,$t2,1
j loop	
	
fim:
la $t1,entrada
li $v0,4

move $a0,$t1
syscall

  li $v0,10
syscall
	