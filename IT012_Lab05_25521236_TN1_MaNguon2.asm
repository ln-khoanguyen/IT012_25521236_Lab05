# Ho ten: Le Nguyen Khoa Nguyen - MSSV: 25521236
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero
  jal  tier
  add  $t0, $v0, $zero  

  # >>> in "Bac: " roi in ket qua cua tier
  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t0, $a0, 101        # kWh <= 100 ?
  bne  $t0, $zero, tier_1
  slti $t0, $a0, 151        # kWh <= 150 ?
  bne  $t0, $zero, tier_2
  slti $t0, $a0, 201        # kWh <= 200 ?
  bne  $t0, $zero, tier_3
  li   $v0, 4               # kWh >= 201
  jr   $ra
  tier_1:
  li   $v0, 1
  jr   $ra
  tier_2:
  li   $v0, 2
  jr   $ra
  tier_3:
  li   $v0, 3
  jr   $ra
