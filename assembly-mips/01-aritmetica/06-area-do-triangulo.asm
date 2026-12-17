.text

addi $t1, $zero, 160     # b = 160
addi $t2, $zero, 120     # h = 120

mult $t1, $t2            
mflo $t3                 # $t3 = 19200

addi $t4, $zero, 2       # divisor = 2

div $t3, $t4             # 19200 / 2
mflo $t3                 # $t3 = 9600