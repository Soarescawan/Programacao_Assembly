.text

addi $t1, $zero, -4

addi $t4, $zero, 9
mult $t1, $t4
mflo $t0

addi $t4, $zero, 7
add $t0, $t0, $t4

addi $t4, $zero, 2
mult $t1, $t4
mflo $t4

addi $t5, $zero, 8
add $t4, $t4, $t5

div $t0, $t4
mflo $t2
mfhi $t3

# ao dividirmos x = -4 o denominador da 0, nao existe divisao por 0