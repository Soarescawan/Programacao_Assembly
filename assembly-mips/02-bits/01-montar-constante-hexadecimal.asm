.text



addi $t7, $zero, 0      # $t7 = 0

# D
sll  $t7, $t7, 4        # abre espaço para 1 dígito
addi $t7, $t7, 13       # D = 13

# E
sll  $t7, $t7, 4
addi $t7, $t7, 14       # E = 14

# C
sll  $t7, $t7, 4
addi $t7, $t7, 12       # C = 12

# A
sll  $t7, $t7, 4
addi $t7, $t7, 10       # A = 10

# D
sll  $t7, $t7, 4
addi $t7, $t7, 13       # D = 13

# A
sll  $t7, $t7, 4
addi $t7, $t7, 10       # A = 10

# 7
sll  $t7, $t7, 4
addi $t7, $t7, 7        # 7 = 7

# 0
sll  $t7, $t7, 4
addi $t7, $t7, 0        # 0 = 0