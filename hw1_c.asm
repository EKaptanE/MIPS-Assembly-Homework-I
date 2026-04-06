# c) (15 + 25) - (9 + 4 - 2)
.data
	val1: .word 15
	val2: .word 25
	val3: .word 9
	val4: .word 4
	val5: .word 2
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 15
	addi $t1, $zero, 25
	add $t2, $t0, $t1 # 15 + 25
	
	addi $t0, $zero, 9
	addi $t1, $zero, 4
	addi $t3, $zero, -2
	add $t4, $t0, $t1 # 9 + 4
	add $t4, $t4, $t3 # 13 - 2
	
	sub $s0, $t2, $t4 # 40 - 11
	# Immediate & Pseudo-Instructions
	li $t0, 15
	li $t1, 25
	add $t2, $t0, $t1 # 15 + 25
	
	li $t3, 9
	li $t4, 4
	add $t5, $t3, $t4 # 9 + 4
	subi $t5, $t5, 2 # 13 - 2
	
	sub $s1, $t2, $t5 # 40 -11
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw $t1, 0($t0)
	lw $t2, 4($t0)
	add $t3, $t1, $t2 # 15 + 25
	
	lw $t1, 8($t0)
	lw $t2, 12($t0)
	lw $t4, 16($t0)
	add $t5, $t1, $t2 # 9 + 4
	sub $t5, $t5, $t4 # 13 - 2
	
	sub $s2, $t3, $t5 # 40 - 11
	sw $s2, 20($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	lw $t2, val3
	lw $t3, val4
	lw $t4, val5
	
	add $t5, $t0, $t1 # 15 + 25
	add $t6, $t2, $t3 # 9 + 4
	sub $t6, $t6, $t4 # 13 - 2
	sub $s3, $t5, $t6 # 40 - 11
	
	sw $s3, result2
	# Program end
	li $v0, 10
	syscall
