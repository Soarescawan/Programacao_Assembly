        .data
pi:     .float 3.14159265
menu:   .asciiz "Escolha a forma:\n1 - Circunferencia\n2 - Triangulo\n3 - Retangulo\nOpcao: "
msgr:   .asciiz "Digite o raio (r): "
msga:   .asciiz "Digite o valor de a: "
msgb:   .asciiz "Digite o valor de b: "
msgarea:.asciiz "Area: "
msginv: .asciiz "Opcao invalida!\n"

.text
main:
       
        li   $v0, 4
        la   $a0, menu
        syscall
        li   $v0, 5
        syscall
        move $t0, $v0           # $t0 = forma (1, 2 ou 3)

        li   $t2, 1
        beq  $t0, $t2, circ
        li   $t2, 2
        beq  $t0, $t2, tri
        li   $t2, 3
        beq  $t0, $t2, ret

        li   $v0, 4             # opcao invalida
        la   $a0, msginv
        syscall
        j    fim


circ:
        li   $v0, 4
        la   $a0, msgr
        syscall
        li   $v0, 5
        syscall
        move $t0, $v0           # $t0 = r

        move $a0, $t0           # argumento: r
        jal  area_circ          # retorno (float) em $f0
        mov.s $f12, $f0

        li   $v0, 4
        la   $a0, msgarea
        syscall
        li   $v0, 2             
        syscall
        j    fim


tri:
        li   $v0, 4
        la   $a0, msga
        syscall
        li   $v0, 5
        syscall
        move $t0, $v0           # $t0 = a

        li   $v0, 4
        la   $a0, msgb
        syscall
        li   $v0, 5
        syscall
        move $t1, $v0           # $t1 = b

        move $a0, $t0
        move $a1, $t1
        jal  area_tri           # retorno  em $f0
        mov.s $f12, $f0

        li   $v0, 4
        la   $a0, msgarea
        syscall
        li   $v0, 2
        syscall
        j    fim

# ---------- Retangulo: a em $t0, b em $t1 ----------
ret:
        li   $v0, 4
        la   $a0, msga
        syscall
        li   $v0, 5
        syscall
        move $t0, $v0           # $t0 = a

        li   $v0, 4
        la   $a0, msgb
        syscall
        li   $v0, 5
        syscall
        move $t1, $v0           # $t1 = b

        move $a0, $t0
        move $a1, $t1
        jal  area_ret           # retorno (inteiro) em $v0
        move $s0, $v0           # guarda o resultado

        li   $v0, 4
        la   $a0, msgarea
        syscall
        li   $v0, 1
        move $a0, $s0
        syscall

fim:
        li   $v0, 10
        syscall


area_circ:
        mul   $t3, $a0, $a0     # r*r
        mtc1  $t3, $f1
        cvt.s.w $f1, $f1        # converte para float
        l.s   $f2, pi
        mul.s $f0, $f1, $f2     # pi * r^2
        jr    $ra

# -
area_tri:
        mul   $t3, $a0, $a1     # a*b
        mtc1  $t3, $f1
        cvt.s.w $f1, $f1
        li    $t4, 2
        mtc1  $t4, $f2
        cvt.s.w $f2, $f2
        div.s $f0, $f1, $f2     # (a*b)/2 (exato, sem truncar)
        jr    $ra


area_ret:
        mul   $v0, $a0, $a1
        jr    $ra