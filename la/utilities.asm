#######################################################################################################################################################################
#Procedure: void exit()
#Functional description: Exit program
#Argument parameters:
#Return Value: None
#Note:
#########################################################################################################################################################################
#Register Usage:
.data
.text
exit:
	#exit the program using syscall 10 - exit
	li $v0, 10
	syscall
end_Exit:
	jr $ra
	
#######################################################################################################################################################################
#Procedure: void printNewLine
#Functional description: Prints a new line
#Argument parameters: none
#Return Value: None
#Note:
#########################################################################################################################################################################
#Register Usage:
.data
__PNL__newline:.asciiz "\n"
.text
printNewLine:
	li $v0, 4
	la $a0, __PNL__newline
	syscall 
endPrintNewLine:
	jr $ra
	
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
	
#######################################################################################################################################################################
#Procedure: void printInt(int)
#Functional description: Prints a int
#Argument parameters: int
#$a0 = value of int to print
#Return Value: None
#Note: $a0 already has value
#########################################################################################################################################################################
#Register Usage:
.data
.text
printInt:
	li $v0, 1
	syscall
endPrintInt:
	jr $ra
	
#######################################################################################################################################################################
#Procedure: void printHex(int)
#Functional description: Prints a hex
#Argument parameters: int
#$a0 = value of hex to print
#Return Value: None
#Note: $a0 already has value
#########################################################################################################################################################################
#Register Usage:
.data
.text
printHex:
	li $v0, 34
	syscall
endPrintHex:
	jr $ra
	
#######################################################################################################################################################################
#Procedure: void printArray
#Functional description: Prints an array
#Argument parameters: none
#$a0 = none
#Return Value: None
#Note:
#########################################################################################################################################################################
#Register Usage:
.data
	my_array: .word 0x1010, 0x1020
		  .word 0x1030, 0x1040
.text
printArray:
	subi $sp, $sp, 36 #one register reserved
	sw $ra, 32($sp)
	sw $s0, 28($sp)
	sw $s1, 24($sp)
	sw $s2, 20($sp)
	sw $s3, 16($sp)
	sw $s4, 12($sp)
	sw $s5, 8($sp)
	sw $s7, 4($sp)
	
	
	
printArrayExit:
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
 


#######################################################################################################################################################################
#Procedure: void temp
#Functional description: Prints a int
#Argument parameters: int
#$a0 = value of int to print
#Return Value: None
#Note: $a0 already has value
#########################################################################################################################################################################
#Register Usage:
.data

.text
temp:
	subi $sp, $sp, 36 #one register reserved
	sw $ra, 32($sp)
	sw $s0, 28($sp)
	sw $s1, 24($sp)
	sw $s2, 20($sp)
	sw $s3, 16($sp)
	sw $s4, 12($sp)
	sw $s5, 8($sp)
	sw $s7, 4($sp)
	
	
tempExit:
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
 
