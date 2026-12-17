.data
vetor1: .word 1,5,4,3,5
vetor2: .word 2,3,4,6,8
soma: .space 40

.text

la $t0,vetor1
la $t1,vetor2
la $t4,soma

li $t8,5 #contador 

loop:   beq $t8,$zero,fim
	lw $t2,0($t0)
	lw $t3,0($t1)
	
	sw $t2,0($t4)
	sw $t3,20($t4)
	
	addi $t0,$t0,4
	addi $t1,$t1,4
	addi $t4,$t4,4
	
	addi $t8,$t8,-1
	
	j loop
	
fim: li $v0,10
	syscall
	