# f) (45 & 25) ^ (~10 | 2)
.data
	val1: .word 45
	val2: .word 25
	val3: .word 10
	val4: .word 2
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 45
	addi $t1, $zero, 25
	and $t2, $t0, $t1 # 45 & 25
	
	addi $t3, $zero, 10
	nor $t3, $t3, $zero # ~10
	addi $t4, $zero, 2
	or $t5, $t3, $t4 # (~10 | 2)
	
	xor $s0, $t2, $t5 # (45 & 25) ^ (~10 | 2)
	# Immediate & Pseudo-Instructions
	li $t0, 45
	li $t1, 25
	and $t2, $t0, $t1 # (45 & 25)
	
	li $t3, 10
	not $t3, $t3 # ~10
	or $t3, $t3, 2 # (~10 | 2)
	
	xor $s1, $t2, $t3 # (45 & 25) ^ (~10 | 2) 
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw $t1, 0($t0)
	lw $t2, 4($t0)
	and $t3, $t1, $t2 # 45 & 25
	
	lw $t4, 8($t0)
	nor $t4, $t4, $zero # ~10
	lw $t5, 12($t0)
	or $t6, $t4, $t5 # (~10 | 2)
	
	xor $s2, $t3, $t6 # (45 & 25) ^ (~10 | 2) 
	sw $s2, 16($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	and $t2, $t0, $t1 # 45 & 25
	
	lw $t3, val3
	not $t3, $t3 # ~10
	lw $t4, val4
	or $t5, $t3, $t4 # (~10 | 2)
	
	xor $s3, $t2, $t5 # (45 & 25) ^ (~10 | 2) 
	sw $s3, result2
	# Program end
	li $v0, 10
	syscall
