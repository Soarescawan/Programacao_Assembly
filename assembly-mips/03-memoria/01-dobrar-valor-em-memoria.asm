.data

.word 5 	#0x10010000
.word -3 	#0x10010004
.word 15 	#0x10010008
.space 4	#reserva essa posicao

.word 10


.text 
lui $t0,0x1001
lw $s0,8($t0)

add $s0,$s0,$s0
sw $s0,12($t0)

lh $s1,4($t0)
lhu $s1,4($t0)	#
lhu $s1,6($t0)	#65355
lh $s1,6($t0)	#-1