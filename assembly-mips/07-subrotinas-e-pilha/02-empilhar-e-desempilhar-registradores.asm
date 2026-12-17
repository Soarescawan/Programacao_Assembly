.text


inicio: 

li $t1,100
li $t2,200
li $t3,300

addiu $sp,$sp,-4
sw $t1,0($sp)

addiu $sp,$sp,-4
sw $t2,0($sp)

addiu $sp,$sp,-4
sw $t3,0($sp)


li $t1,0
li $t2,0
li $t3,0

lw $t1,0($sp)
addiu $sp,$sp,4

lw $t2,0($sp)
addiu $sp,$sp,4

lw $t3,0($sp)
addiu $sp,$sp,4


main:
li $t0,15
li $t1,20
li $t8,30

addiu $sp,$sp,-4
sw $t0,0($sp)
addiu $sp,$sp,-4
sw $t1,0($sp)
addiu $sp,$sp,-4
sw $t8,0($sp)

lw $t2,0($sp) # carrega o utlimo valor da pilha que foi colocado
sw $zero,0($sp)
addiu $sp,$sp,4 # desempilha

lw $t3,0($sp) # carrega o antepenultimo da pilha
sw $zero,0($sp)
addiu $sp,$sp,4 # desempilha

lw $t4,0($sp) # carrega o antepenultimo da pilha
sw $zero,0($sp)
addiu $sp,$sp,4 # desempilha