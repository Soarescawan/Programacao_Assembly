.text

addi $t5, $zero, 2       # x = 2

mult $t5, $t5             # x²
mflo $t0                  # t0 = x²

addi $t1, $zero, 3
mult $t0, $t1             # 3x²
mflo $t0                  # t0 = 3x²

addi $t1, $zero, 5
mult $t5, $t1             # 5x
mflo $t1                  # t1 = 5x

sub $t6, $t0, $t1         # 3x² - 5x

addi $t1, $zero, 13
add $t6, $t6, $t1         # y = 3x² - 5x + 13