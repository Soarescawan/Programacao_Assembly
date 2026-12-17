.text


addi $t1, $zero, 0xAAAA
sll  $t1, $t1, 16
addi $t1, $t1, 0xAAAA


srl  $t2, $t1, 1

# OR entre t1 e t2
or   $t3, $t1, $t2

# AND entre t1 e t2
and  $t4, $t1, $t2

#xor antre t1 e t2
xor  $t5, $t1, $t2

