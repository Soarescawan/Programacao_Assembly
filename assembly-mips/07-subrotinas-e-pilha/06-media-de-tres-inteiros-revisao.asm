.data 
string: .asciiz "\nInsira o primiero valor: "
string1: .asciiz "\nInsira o segundo valor: "
string2: .asciiz "\nInsira o terceiro valor: "
string3: .asciiz "\nA media é: "


.text
main:
la $t1,string
la $t2,string1
la $t3,string2
la $t4,string3


li $v0,4
move $a0,$t1
syscall

li $v0,5
syscall
move $t8,$v0

li $v0,4
move $a0,$t2
syscall

li $v0,5
syscall
move $a1,$v0

li $v0,4
move $a0,$t3
syscall

li $v0,5
syscall
move $a2,$v0

move $a0,$t8

jal media

la $t1,string3
move $t2,$v0

li $v0,4
move $a0,$t1
syscall

li $v0,1
move $a0,$t2
syscall

li $v0,10
syscall

media:


add $a1,$a2,$a1
add $a1,$a1,$a0

li $s1,3
div $a1,$s1
mflo $v0

jr $ra



