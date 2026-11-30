# Ho ten: Le Nguyen Khoa Nguyen - MSSV: 25521236
# Ma nguon 7 -- sum2: $v0 = tier($a0) + tier($a1)
sum2:
  addi $sp, $sp, -12      # cap phat khung 12 byte cho $ra, $s0, $s1
  sw   $ra, 8($sp)
  sw   $s0, 4($sp)
  sw   $s1, 0($sp)

  add  $s1, $a1, $zero    
  jal  tier              
  add  $s0, $v0, $zero    

  add  $a0, $s1, $zero   
  jal  tier              
  add  $v0, $s0, $v0      

  lw   $s1, 0($sp)        # khoi phuc thanh ghi
  lw   $s0, 4($sp)
  lw   $ra, 8($sp)
  addi $sp, $sp, 12       # giai phong khung ngan xep
  jr   $ra
