.data 
a: .word 3 	#0x10010000
b: .word 5 	#0x10010004
y: .space 4 	#0x10010008



.text

lui $t0,0x1001

lw $s0,0($t0)
lw $s1,4($t0)

addi $s2,$zero,32

mult $s0,$s1
mflo $s3

mult $s3,$s2
mflo $s3

add,$s4,$zero,-3

mult $s4,$s0
mflo $s4

addi $s2,$zero,7

mult $s2,$s1
mflo $k0

sub $fp,$k0,13

add $t1,$fp,$s3
