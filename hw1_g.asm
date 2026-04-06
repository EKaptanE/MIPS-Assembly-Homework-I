# g) ~(18 | 12) & (22 | 8 | ~(~14 & 6))
.data
	val1: .word 18
	val2: .word 12
	val3: .word 22
	val4: .word 8
	val5: .word 14
	val6: .word 6
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 18
	addi $t1, $zero, 12
	or $t2, $t0, $t1 # (18 | 12)
	nor $t2, $t2, $zero # ~(18 | 12)
	
	addi $t3, $zero, 14
	nor  $t3, $t3, $zero    # ~14
	addi $t4, $zero, 6
	and  $t5, $t3, $t4      # (~14 & 6)
	nor  $t5, $t5, $zero    # ~(~14 & 6)
	
	addi $t6, $zero, 22
	addi $t7, $zero, 8
	or   $t8, $t6, $t7
	or   $t8, $t8, $t5      # (22 | 8 | ~(~14 & 6))
	
	and  $s0, $t2, $t8 # ~(18 | 12) & (22 | 8 | ~(~14 & 6))
	# Immediate & Pseudo-Instructions
	li $t0, 18
	li $t1, 12
	or $t2, $t0, $t1 # (18 | 12)
	not $t2, $t2 # ~(18 | 12)

	li $t3, 14
	not $t3, $t3 # ~14
	and $t3, $t3, 6 # (~14 & 6)
	not $t3, $t3 # ~(~14 & 6)

	li $t4, 22
	li $t5, 8
	or $t6, $t4, $t5  # 22 | 8
	or $t6, $t6, $t3 # (22 | 8 | ~(~14 & 6))
	
	and $s1, $t2, $t6 # ~(18 | 12) & (22 | 8 | ~(~14 & 6))
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw  $t1, 0($t0)
	lw  $t2, 4($t0)
	or  $t3, $t1, $t2 # (18 | 12)
	nor $t3, $t3, $zero # ~(18 | 12)

	lw  $t1, 16($t0)
	nor $t1, $t1, $zero # ~14
	lw  $t2, 20($t0)
	and $t4, $t1, $t2 # (~14 & 6)
	nor $t4, $t4, $zero # ~(~14 & 6)

	lw $t1, 8($t0)
	lw $t2, 12($t0)
	or $t5, $t1, $t2 # 22 | 8
	or $t5, $t5, $t4 # (22 | 8 | ~(~14 & 6))

	and $s2, $t3, $t5 # ~(18 | 12) & (22 | 8 | ~(~14 & 6))
	sw $s2, 24($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	or $t0, $t0, $t1 # (18 | 12)
	not $t0, $t0 # ~(18 | 12)
	
	lw $t1, val5
	not $t1, $t1 # ~14
	lw $t2, val6
	and $t1, $t1, $t2 # (~14 & 6)
	not $t1, $t1 # ~(~14 & 6)

	lw $t2, val3
	lw $t3, val4
	or $t2, $t2, $t3 # 22 | 8
	or $t2, $t2, $t1 # (22 | 8 | ~(~14 & 6))

	and $s3, $t0, $t2 # ~(18 | 12) & (22 | 8 | ~(~14 & 6))
	sw $s3, result2
	# Program end
	li $v0, 10
	syscall
