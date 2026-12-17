.data
a: .word -3
b: .word 7
c: .word 5
d: .word -2
e: .word 8
x: .word 4
y: .space 4

.text
    # Esse foi o mias dificil 
 
    lw $t0, a
    lw $t1, b
    lw $t2, c
    lw $t3, d
    lw $t4, e
    lw $t5, x

    # -a
    sub $t6, $zero, $t0

    # (-a)x
    mul $t6, $t6, $t5

    # (-a)x + b
    add $t6, $t6, $t1

    # ((-a)x + b)x
    mul $t6, $t6, $t5

    # ((-a)x + b)x - c
    sub $t6, $t6, $t2

    # (((-a)x + b)x - c)x
    mul $t6, $t6, $t5

    # (((-a)x + b)x - c)x + d
    add $t6, $t6, $t3

    # (((( -a)x + b)x - c)x + d)x
    mul $t6, $t6, $t5

    # (((( -a)x + b)x - c)x + d)x - e
    sub $t6, $t6, $t4

    # Guarda o resultado em y
    sw $t6, y