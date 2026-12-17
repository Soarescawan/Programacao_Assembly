.text

ori $t1, $zero, 0x01     # t1 = 0x00000001

sll $t2, $t1, 1          # t2 = 0x00000002
or  $t1, $t1, $t2        # t1 = 0x00000003

sll $t2, $t1, 2          # t2 = 0x0000000C
or  $t1, $t1, $t2        # t1 = 0x0000000F

sll $t2, $t1, 4          # t2 = 0x000000F0
or  $t1, $t1, $t2        # t1 = 0x000000FF

sll $t2, $t1, 8          # t2 = 0x0000FF00
or  $t1, $t1, $t2        # t1 = 0x0000FFFF

sll $t2, $t1, 16         # t2 = 0xFFFF0000
or  $t1, $t1, $t2        #t1 = 0xFFFFFFFF