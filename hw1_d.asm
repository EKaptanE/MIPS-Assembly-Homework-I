# d) (-30) + (-10) - ((-8) - (-12) + 25)
.data
	val1: .word -30
	val2: .word -10
	val3: .word -8
	val4: .word -12
	val5: .word 25
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, -30
	addi $t1, $zero, -10
	add $t2, $t0, $t1 # -30 - 10
	
	addi $t3, $zero, -8
	addi $t4, $zero, -12
	sub $t5, $t3, $t4 # -8 - (-12)
	addi $t0, $zero, 25
	add $t6, $t5, $t0 # 4 + 25
	
	sub $s0, $t2, $t6 # -40 - 29 = -69
	# Immediate & Pseudo-Instructions
	li $t0, -30
	li $t1, -10
	add $t2, $t0, $t1 # -30 - 10
	
	li $t3, -8
	li $t4, -12
	li $t5, 25
	sub $t6, $t3, $t4 # - 8 - (-12)
	add $t6, $t6, $t5 # 4 + 25 
	
	sub $s1, $t2, $t6 # -40 - 29
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw $t1, 0($t0)
	lw $t2, 4($t0)
	add $t3, $t1, $t2 # -30 - 10
	
	lw $t1, 8($t0)
	lw $t2, 12($t0)
	lw $t4, 16($t0)
	sub $t5, $t1, $t2 # - 8 - (-12)
	add $t5, $t5, $t4 # 4 + 25
	
	sub $s2, $t3, $t5 # -40 - 29
	sw $s2, 20($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val1
	lw $t1, val2
	lw $t2, val3
	lw $t3, val4
	lw $t4, val5
	
	add $t5, $t0, $t1 # -30 - 10
	sub $t6, $t2, $t3 # -8 - (-12)
	add $t6, $t6, $t4 # 4 + 25
	sub $s3, $t5, $t6 # -40 - 29
	
	sw $s3, result2
	# Program end
	li $v0, 10
	syscall
