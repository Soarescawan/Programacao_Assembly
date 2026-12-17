.data 
string: .asciiz "Digite o primeiro numero: "
string1: .asciiz "\nDigite o segundo numero: "


.text 

main:

jal soma

  move $a0,$v0
  
 li $v0,1
 syscall
 
  li $v0,10
 syscall


soma:
la $t0,string
la $t1,string1

li $v0,4 #frase pro usuario primeiro numero
move $a0,$t0
syscall

li $v0,5
syscall
move $t2,$v0

li $v0,4 #frase pro usuario segundo numero
move $a0,$t1
syscall

li $v0,5
syscall

move $t3,$v0

add $v0,$t2,$t3


jr $ra


