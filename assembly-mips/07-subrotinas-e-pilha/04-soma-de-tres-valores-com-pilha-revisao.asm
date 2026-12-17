.text

main:
li $t0,150 #x 
li $t1,230 #y
li $t2,991 #z
li $t3,0   #resultado

move $a0,$t0
move $a1,$t1
move $a2,$t2

jal soma3

move $t3,$v0

soma3:

addiu $sp,$sp,-8
sw $ra,0($sp)
sw $a2,4($sp)

jal soma

addiu $sp,$sp,4
sw $a2,4($sp)

move $a0,$v0
move $a1,$a2

j soma

addiu $sp,$sp,4
sw $ra,0($sp)

jr $ra
soma:

add $v0,$a0,$a1
jr $ra
