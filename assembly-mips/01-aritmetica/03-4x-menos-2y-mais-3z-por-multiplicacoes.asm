#Escreva um programa que calcule o valor de
#4x - 2y + 3z (armazene os valores de x, y e z em $t1, $t2 e $t3,
#respectivamente) e coloque o resultado em $t7. Faça testes com alguns
#valores diferentes de x, y e z. Utilize apenas instruções já vistas na
#disciplina.

.text 

li $t1,1 #x
li $t2,1 #y
li $t3,1 #z

li $t4,4
li $t5,2
li $t6,3

mult $t1,$t4
mflo $s0

mult $t2,$t5
mflo $s1

mult $t3,$t6
mflo $s2

sub $s3,$s0,$s1
add $t7,$s3,$s2





