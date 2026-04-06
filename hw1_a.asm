# a) 12 + 22 + 32 + 42
.data
	val1: .word 12
	val2: .word 22
	val3: .word 32
	val4: .word 42
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 12
	addi $t1, $zero, 22
	add $t2, $t0, $t1 # 12 + 22
	
	addi $t0, $zero, 32
	addi $t1, $zero, 42
	add $t3, $t0, $t1 # 32 + 42
	
	add $s0, $t3, $t2 # sum
	# Immediate & Pseudo-Instructions
	li $t0, 12
	li $t1, 22
	li $t2, 32
	li $t3, 42
	
	add $t4, $t0, $t1 # 12 + 22
	add $t5, $t2, $t3 # 32 + 42
	add $s1, $t4, $t5 # sum
	# Memory & Basic Instructions
	
	lui $t0, 0x1001
	lw $t1, 0($t0)
	lw $t2, 4($t0)
	lw $t3, 8($t0)
	lw $t4, 12($t0)
	
	add $t5, $t1, $t2 # 12 + 22
	add $t6, $t3, $t4 # 32 + 42
	add $s2, $t5, $t6 # sum
	
	sw $s2, 16($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	lw $t2, val3
	lw $t3, val4
	
	add $t4, $t0, $t1
	add $t5, $t2, $t3
	add $s3, $t4, $t5
	sw $s3, result2
	
	# Program end
	li $v0, 10
	syscall
