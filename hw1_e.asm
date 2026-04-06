# e) (-15) - (60 - (20 - (45 - 5)))
.data
	val1: .word -15
	val2: .word 60
	val3: .word 20
	val4: .word 45
	val5: .word 5
	result1: .word 0
	result2: .word 0
	.text
	
main:
	# Immediate & Basic Instructions
	addi $t0, $zero, 45
	addi $t1, $zero, 5
	sub $t2, $t0, $t1 # 45 - 5
	
	addi $t3, $zero, 20
	sub $t4, $t3, $t2 # 20 - 40
	
	addi $t5, $zero, 60
	sub $t6, $t5, $t4 # 60 - (-20)
	
	addi $t7, $zero, -15
	sub $s0, $t7, $t6 # -15 - 80
	# Immediate & Pseudo-Instructions
	li $t0, 45
	li $t1, 5
	sub $t2, $t0, $t1 # 45 - 5
	
	li $t3, 20
	sub $t4, $t3, $t2 # 20 - 40
	
	li $t5, 60
	sub $t6, $t5, $t4 # 60 - (-20)
	
	li $t7, -15
	sub $s1, $t7, $t6 # -15 - 80
	# Memory & Basic Instructions
	lui $t0, 0x1001
	lw $t1, 12($t0)
	lw $t2, 16($t0)
	sub $t3, $t1, $t2 # 45 -5
	
	lw $t4, 8($t0)
	sub $t5, $t4, $t3 # 20 - 40
	
	lw $t6, 4($t0)
	sub $t7, $t6, $t5 # 60 - (-20)
	
	lw $t8, 0($t0)
	sub $s2, $t8, $t7 # -15 -80
	sw $s2, 20($t0)
	# Memory & Pseudo-Instructions
	lw $t0, val4
	lw $t1, val5
	sub $t2, $t0, $t1 # 45 - 5
	
	lw $t3, val3
	sub $t2, $t3, $t2 # 20 - 40
	
	lw $t4, val2
	sub $t2, $t4, $t2 # 60 - (-20)
	
	lw $t5, val1
	sub $s3, $t5, $t2 # -15 -80
	sw $s3, result2
	# Program end
	li $v0, 10
	syscall
