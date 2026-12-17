.text

li $a0,10
li $a1,11

jal soma

nop


soma:
	add $v0,$a0,$a1
	jr $ra
