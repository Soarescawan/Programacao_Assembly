.data
N: .word 2
A: .space 4

.text 
lui $t0,0x1001
lw $t1,0($t0)
addi $t6,$zero,2

addi $t2,$zero,0
addi $s2,$zero,1
loop:	slt $t4,$t1,$t2   #n<i aqui vai entrar2<2 e dar zero ja que o produtorio me fornece isso
	bne $t4,$zero,fim #so pula se sao diferentes
	div $t2,$t6
	mflo $t7
	add $t3,$t7,$t1
	mult $t3,$s2
	mflo $s2
	sw $s2,4($t0)
	addi $t2,$t2,1
	j loop


fim:
