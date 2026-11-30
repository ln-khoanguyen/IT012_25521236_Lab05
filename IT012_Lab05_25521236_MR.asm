# Ho ten: Le Nguyen Khoa Nguyen - MSSV: 25521236
# Phan Mo rong: Tinh tong mang bang de quy (sum_rec)

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100

.text
.globl main
main:
  la   $a0, usage_arr         
  li   $a1, 12                
  jal  sum_rec

  add  $a0, $v0, $zero        # in tong tra ve
  li   $v0, 1
  syscall

  li   $v0, 10                # ket thuc chuong trinh
  syscall

# sum_rec: $a0 = dia chi phan tu dau, $a1 = so phan tu n
# Tra ve: $v0 = tong n phan tu
# Thanh ghi su dung: $ra, $s0, $a0, $a1, $v0
sum_rec:
  beq  $a1, $zero, base_case  # neu n == 0 thi tra ve 0

  addi $sp, $sp, -8           # cap phat khung ngan xep 8 byte
  sw   $ra, 4($sp)            
  sw   $s0, 0($sp)          

  lw   $s0, 0($a0)           
  addi $a0, $a0, 4           
  addi $a1, $a1, -1           
  jal  sum_rec                # goi de quy: $v0 = sum_rec(arr + 1, n - 1)

  add  $v0, $v0, $s0          # $v0 = arr[0] + tong (n - 1) phan tu con lai

  lw   $s0, 0($sp)            
  lw   $ra, 4($sp)            
  addi $sp, $sp, 8            # giai phong khung ngan xep
  jr   $ra

base_case:
  li   $v0, 0                 # truong hop co so: n == 0 -> tong = 0
  jr   $ra
