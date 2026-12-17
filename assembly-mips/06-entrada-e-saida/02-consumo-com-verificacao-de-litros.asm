.data 
media: .space 400 #memeoria para os 100 numeros
string: .asciiz "\nInsira a Km: "
string1: .asciiz "Insira os litros: "
string2: .asciiz "media por litros: "
string3: .asciiz "Divisao por 0 litros,voce nao teve uma media. insira outra vez a km : "


.text

la $t5,media 


loop: 
	li $v0,4
	la $a0,string #IMPRIME FRASE COMPLETA
	syscall

	li $v0,5
	syscall #le valor do usuario
	move $t0,$v0 #guadra o km

	beq $t0,$zero,fim
	
	li $v0,4
	la $a0,string1 #IMPRIME FRASE COMPLETA litros
	syscall

	li $v0,5
	syscall #le valor do usuario
	move $t1,$v0 #guadra o litro
	
	beq $t1,$zero,divisao
	
	div $t0,$t1
	mflo $t2
	
	sw $t2,0($t5)
	addi $t5,$t5,4
	
	li $v0,4
	la $a0,string2 #Iimprime media 
	syscall
	
	li $v0,1
	move $a0,$t2
	syscall #le valor do usuario
	
	
	
	

	j loop
divisao:
li $v0,4
	la $a0,string3 #IMPRIME FRASE COMPLETA
	syscall
	j loop
fim:
	li $v0,10
	syscall