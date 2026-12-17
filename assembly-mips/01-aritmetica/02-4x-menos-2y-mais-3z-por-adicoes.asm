.text

addi $t1, $zero, 1  #x=1
addi $t2, $zero, 1   #y=1
addi $t3, $zero, 1  #z=1
add  $t7, $t1, $t1
add  $t7, $t7, $t1
add  $t7, $t7, $t1

sub  $t7, $t7, $t2
sub  $t7, $t7, $t2

add  $t7, $t7, $t3
add  $t7, $t7, $t3
add  $t7, $t7, $t3