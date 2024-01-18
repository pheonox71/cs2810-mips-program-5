.data 
	prompt1: .asciiz "Enter the multiplicand: "
	prompt2: .asciiz "Enter the multiplier: "


.text
main:
	la $a0, prompt1
	jal printString
	jal readInt
	move $s0, $v0
	
	la $a0, prompt2
	jal printString
	jal readInt
	move $s1, $v0
	
	move $a0, $s0
	move $a1, $s1
	jal multiply

	move $a0, $v0
	li $v0, 1
	syscall
end:
	li $v0, 10
	syscall



#######################################################################################################################################################################
#Procedure: int multiply(int l, int m, int n)
#Functional description: Prints a int
#Argument parameters: int
#$a0 = value of int to print
#Return Value: if n==1(return m)
#	else return int(m+m, n-1)
#Note: $a0 already has value
#########################################################################################################################################################################
#Register Usage:
.data

.text
multiply:
	subi $sp, $sp, 36 #one register reserved
	sw $ra, 32($sp)
	sw $s0, 28($sp)
	sw $s1, 24($sp)
	sw $s2, 20($sp)
	sw $s3, 16($sp)
	sw $s4, 12($sp)
	sw $s5, 8($sp)
	sw $s7, 4($sp)
	
	move $s1, $a0
	move $s2, $a1
	move $s0, $zero
	
multiplyRecursive:	
	
	
	beq $s2, 0, multiplyRecursiveExit
	
	add $s0, $s0, $s1
	subi $s2, $s2, 1
	
	j multiplyRecursive
	
multiplyRecursiveExit:
	j multiplyExit
	
multiplyExit:
	move $v0, $s0
	#restore registers from stack
	lw $ra, 32($sp)
	lw $s0, 28($sp)
	lw $s1, 24($sp)
	lw $s2, 20($sp)
	lw $s3, 16($sp)
	lw $s4, 12($sp)
	lw $s5, 8($sp)
	lw $s7, 4($sp)
	addi $sp, $sp, 36
	#end restore registers
	jr $ra
 

#######################################################################################


#######################################################################################################################################################################
#Procedure: void printString(string)
#Functional description: Prints a string
#Argument parameters: string
#$a0 = address of string to print
#Return Value: None
#Note: $a0 already has address
#########################################################################################################################################################################
#Register Usage:
.data
.text
printString:
	
	li $v0, 4
	syscall
endPrintString:
	jr $ra

#######################################################################################################################################################################
#Procedure: int readInt()
#Functional description: captures a int input
#Argument parameters: none
#Return Value: int captured
#Note:
#########################################################################################################################################################################
#Register Usage:
.data
.text
readInt:
	li $v0, 5
	syscall
endReadInt:
	jr $ra