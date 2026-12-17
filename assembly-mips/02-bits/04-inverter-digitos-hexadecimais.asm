.text


#colocar a sequencia ate 8 jeito mais facil éfazer 1 por 1
ori  $t1, $zero, 0x1234
sll  $t1, $t1, 16
ori  $t1, $t1, 0x5678

# começa em zero
or   $t2, $zero, $zero

#  pega 8
sll  $t2, $t2, 4
sll  $t3, $t1, 28
srl  $t3, $t3, 28
or   $t2, $t2, $t3

# pega 7
sll  $t2, $t2, 4
sll  $t3, $t1, 24
srl  $t3, $t3, 28
or   $t2, $t2, $t3

# pega 6
sll  $t2, $t2, 4
sll  $t3, $t1, 20
srl  $t3, $t3, 28
or   $t2, $t2, $t3

# : pega 5
sll  $t2, $t2, 4
sll  $t3, $t1, 16
srl  $t3, $t3, 28
or   $t2, $t2, $t3

#pega 4
sll  $t2, $t2, 4
sll  $t3, $t1, 12
srl  $t3, $t3, 28
or   $t2, $t2, $t3

# pega 3
sll  $t2, $t2, 4
sll  $t3, $t1, 8
srl  $t3, $t3, 28
or   $t2, $t2, $t3

# pega 2
sll  $t2, $t2, 4
sll  $t3, $t1, 4
srl  $t3, $t3, 28
or   $t2, $t2, $t3

# pega 1
sll  $t2, $t2, 4
srl  $t3, $t1, 28
or   $t2, $t2, $t3