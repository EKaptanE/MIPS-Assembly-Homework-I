# b) 150 - 60 - 45 - 15
.data
	val1: .word 150
	val2: .word 60
	val3: .word 45
	val4: .word 15
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 150
	addi $t1, $zero, -60
	add $t2, $t0, $t1 # 150 - 60
	
	addi $t0, $zero, -45
	addi $t1, $zero, -15
	add $t3, $t0, $t1 # -45 - 15
	
	add $s0, $t3, $t2 # sum
	# Immediate & Pseudo-Instructions
	li $t0, 150
	
	subi $t1, $t0, 60 # 150 - 60
	subi $t2, $t1, 45 # 90 - 45
	subi $s1, $t2, 15 # 45 - 15
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw $t1, 0($t0)
	lw $t2, 4($t0)
	lw $t3, 8($t0)
	lw $t4, 12($t0)
	
	sub $t5, $t1, $t2 # 150 - 90 
	sub $t5, $t5, $t3 # 90 - 45
	sub $s2, $t5, $t4 # 45 - 15
	
	sw $s2, 16($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	lw $t2, val3
	lw $t3, val4
	
	sub $t4, $t0, $t1 # 150 - 60
	sub $t4, $t4, $t2 # 90 - 45
	sub $s3, $t4, $t3 # 45 - 15
	sw $s3, result2
	
	# Program end
	li $v0, 10
	syscall
