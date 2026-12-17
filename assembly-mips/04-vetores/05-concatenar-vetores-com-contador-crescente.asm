.data 
vetor1: .word 1,5,4,3,5
vetor2: .word 2,3,4,6,8
saida: .space 40

la $t1,vetor1
la $t2,vetor2
la $t3,saida

li $t0,0 # contador 

entrada: slti $k0,$t0,5
	beq $k0,$zero,fim
	
	lw $s1,0($t1)
	lw $s2,0($t2)
	
	sw $s1,0($t3)
	sw $s2,20($t3)
	
	addi $t1,$s1,4
	addi $t2,$s2,4
	addi $t3,$t3,4
	addi $t0,$t0,1
	
	j entrada
	
		
		
	fim:nop
#fim:la $s2,saida
 #   li $t0,0
    
    
#t#est: slti $k0,$t0,10
#beq $k0,$zero,final
	
#	j test 
	
#final:li $v0,10
#	syscall
	