# h) (0x5A & 0xFF) | ((0xC3 & 0x0F) ^ 0x0B)
.data
	val1: .word 0x5A
	val2: .word 0xFF
	val3: .word 0xC3
	val4: .word 0x0F
	val5: .word 0x0B
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 0x5A
	addi $t1, $zero, 0xFF
	and  $t2, $t0, $t1 # (0x5A & 0xFF)

	addi $t3, $zero, 0xC3
	addi $t4, $zero, 0x0F
	and  $t5, $t3, $t4 # (0xC3 & 0x0F)
	addi $t6, $zero, 0x0B
	xor  $t7, $t5, $t6 # ((0xC3 & 0x0F) ^ 0x0B)

	or   $s0, $t2, $t7 # (0x5A & 0xFF) | ((0xC3 & 0x0F) ^ 0x0B)
	# Immediate & Pseudo-Instructions
	li $t0, 0x5A
	li $t1, 0xFF
	and $t2, $t0, $t1 # (0x5A & 0xFF)

	li $t3, 0xC3
	li $t4, 0x0F
	and $t5, $t3, $t4 # (0xC3 & 0x0F)
	xor $t5, $t5, 0x0B # ((0xC3 & 0x0F) ^ 0x0B)
	
	or   $s1, $t2, $t5 # (0x5A & 0xFF) | ((0xC3 & 0x0F) ^ 0x0B)
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw $t1, 0($t0)
	lw $t2, 4($t0)
	and $t3, $t1, $t2 # (0x5A & 0xFF)

	lw   $t1, 8($t0)
	lw   $t2, 12($t0)
	and  $t4, $t1, $t2 # (0xC3 & 0x0F)
	lw   $t1, 16($t0)
	xor  $t5, $t4, $t1 # ((0xC3 & 0x0F) ^ 0x0B)

	or   $s2, $t3, $t5 # (0x5A & 0xFF) | ((0xC3 & 0x0F) ^ 0x0B)
	sw   $s2, 20($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	and $t2, $t0, $t1 # (0x5A & 0xFF)

	lw $t0, val3
	lw $t1, val4
	and $t0, $t0, $t1 # (0xC3 & 0x0F)
	lw $t1, val5
	xor $t0, $t0, $t1 # ((0xC3 & 0x0F) ^ 0x0B)

	or $s3, $t2, $t0 # (0x5A & 0xFF) | ((0xC3 & 0x0F) ^ 0x0B)
	sw $s3, result2
	# Program end
	li $v0, 10
	syscall
