.data
string: .asciiz "meu professor é muito bom"

.text

la $t0,string
#la $t1,string

li $t2,32 #espaco e pode ser usado para calcular diferenca de letra
li $t1,1 # acompanha pra saber qual letra é

loop:lb $t4,0($t0)
	beq $t4,$zero,fim
	beq $t4,$t2,espaco
	beq $t1,$zero,proximo
	
	addi $t3,$t4,-32
	
	sb $t3,0($t0)
	li $t1,0
	j loop
	
proximo:
	addi $t0,$t0,1
	j loop
espaco:
	li $t1,1
	
	j proximo
	
fim: li $v0,10
	syscall
		

 


