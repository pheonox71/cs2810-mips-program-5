# Author: Chance Hardman
# Date: 11/21/2022
# Description: Parse MIPS instructions based on opcode and print message

.globl main, decode_instruction, process_instruction, print_hex_info			# Do not remove this line

# Data for the program goes here
.data
	process: .asciiz "\nNow processing instruction "
	opcode_num: .asciiz "\tThe opcode value is: "
	newLine: .asciiz "\n"

	# number of test cases
	CASES: .word 5
	# array of pointers (addresses) to the instructions
	instructions:	.word 0x01095020, 		# add $t2, $t0, $t1
			.word 0x1220002C,  		# beqz $s1, label
			.word 0x3C011001,		# lw $a0, label($s0)
			.word 0x24020004,		# li $v0, 4
			.word 0x08100002		# j label
	
	# You may use this array of labels to print the different instructions type messages
	inst_types: .word inst_0, inst_other, inst_2_3, inst_2_3, inst_4_5, inst_4_5

	inst_0:		.asciiz "\tR-Type Instruction\n"
	inst_other:	.asciiz "\tUnsupported Instruction\n"
	inst_2_3:	.asciiz "\tUnconditional Jump\n"
	inst_4_5:	.asciiz "\tConditional Jump\n"

# Code goes here
.text
main:
	# Task 1A: Loop over the array of instructions 
	move $s0, $zero
	lw $s1, CASES
	subi $s1, $s1, 1
	li $t0, 4
	mul $s1, $s1, $t0
loop_array:
	
	# 	Set registers and call: print_hex_info
	la $a0, process
	lw $a1, instructions($s0)
	jal print_hex_info
	
	# 	Set registers and call: decode_instruction 
	lw $a0, instructions($s0)
	jal decode_instruction
	move $s2, $v0
	
	move $a0, $s2
	jal print_opcode_type
	
	#Set registers and call: print_hex_info for opcode_num string
	la $a0, opcode_num
	move $a1, $s2
	jal print_hex_info
	
	
	# Update branch and index values
	
	beq $s0, $s1, end_main
	addi $s0, $s0, 4
	j loop_array		# end of loop
		
	
end_main:
	li $v0, 10		# 10 is the exit program syscall
	syscall			# execute call
###############################################################

## Other procedures here
###############################################################
# Fetch instruction to correct procedure based on opcode for
# instruction parsing.
# Argument parameters:
# $a0 - input, 32-bit instruction to process (required)
# Return Value:
# $v0 - output, instruction opcode (bits 31-26) value (required)
# Uses: 
# $s0: for input parameter (required)
# $s1: for opcode value (required)
decode_instruction:
 ##### Begin Save registers to Stack
	subi  $sp, $sp, 36
	sw   $ra, 32($sp)
	sw   $s0, 28($sp)
	sw   $s1, 24($sp)
	sw   $s2, 20($sp)
	sw   $s3, 16($sp)
	sw   $s4, 12($sp)
	sw   $s5, 8($sp)
	sw   $s6, 4($sp)
	sw   $s7, 0($sp)
	##### End Save registers to Stack


 # Your function "real" code begins here
 	move $s0, $a0

 # Isolate opcode (bits 31-26) 1111 1100 0000 0000 0000 0000 0000 0000
	
	#sll $s1, $s0, 27
	srl $s1, $s0, 26
 # Task 3 (later): Set/Values call process_instruction_procedure
 # Set return value
	move $v0, $s1
end_decode_instruction:
 ##### Begin Restore registers from Stack
	lw   $ra, 32($sp)
	lw   $s0, 28($sp)
	lw   $s1, 24($sp)
	lw   $s2, 20($sp)
	lw   $s3, 16($sp)
	lw   $s4, 12($sp)
	lw   $s5, 8($sp)
	lw   $s6, 4($sp)
	lw   $s7, 0($sp)
	addi $sp, $sp, 36
	##### End Restore registers from Stack
 jr $ra
 
 
#####################################################################################
# Print Opcode Type
# Argument parameters:
# $a0 - input, 32-bit instruction to process
# Uses:
print_opcode_type:
##### Begin Save registers to Stack
	subi  $sp, $sp, 36
	sw   $ra, 32($sp)
	sw   $s0, 28($sp)
	sw   $s1, 24($sp)
	sw   $s2, 20($sp)
	sw   $s3, 16($sp)
	sw   $s4, 12($sp)
	sw   $s5, 8($sp)
	sw   $s6, 4($sp)
	sw   $s7, 0($sp)
	##### End Save registers to Stack

 # Your function code begins here
 	move $s0, $a0
 	li $t0, 4
 	mul $s0, $s0, $t0
 	bge $s0, 24, unsupported_instruction
 	
 	lw $a0, inst_types($s0)
	li $v0, 4
	syscall
	
 	j end_print_opcode_type
 	
unsupported_instruction:
	li $t0, 4
	lw $a0, inst_types($t0)
	li $v0, 4
	syscall
	j end_print_opcode_type
end_print_opcode_type:
 ##### Begin Restore registers from Stack
	lw   $ra, 32($sp)
	lw   $s0, 28($sp)
	lw   $s1, 24($sp)
	lw   $s2, 20($sp)
	lw   $s3, 16($sp)
	lw   $s4, 12($sp)
	lw   $s5, 8($sp)
	lw   $s6, 4($sp)
	lw   $s7, 0($sp)
	addi $sp, $sp, 36
	##### End Restore registers from Stack
    	jr $ra


process_instruction:

###############################################################
# Print Message based on opcode type
#
# $a0 - Message to print
# $a1 - Value to print
# Uses $s0: address of string for $a0 (required)
# Uses $s1: value from $a1 (required)
print_hex_info:
	##### Begin Save registers to Stack
	subi  $sp, $sp, 36
	sw   $ra, 32($sp)
	sw   $s0, 28($sp)
	sw   $s1, 24($sp)
	sw   $s2, 20($sp)
	sw   $s3, 16($sp)
	sw   $s4, 12($sp)
	sw   $s5, 8($sp)
	sw   $s6, 4($sp)
	sw   $s7, 0($sp)
	##### End Save registers to Stack

	# Now your function begins here
	move $s0, $a0
	move $s1, $a1
	
	li $v0, 4				# print message
	move $a0, $s0
	syscall
	
	li $v0, 34				# print address in hex value
	move $a0, $s1
	syscall
	
	li $v0, 4				# print message
	la $a0, newLine
	syscall

end_print_hex_info:
	##### Begin Restore registers from Stack
	lw   $ra, 32($sp)
	lw   $s0, 28($sp)
	lw   $s1, 24($sp)
	lw   $s2, 20($sp)
	lw   $s3, 16($sp)
	lw   $s4, 12($sp)
	lw   $s5, 8($sp)
	lw   $s6, 4($sp)
	lw   $s7, 0($sp)
	addi $sp, $sp, 36
	##### End Restore registers from Stack
	
    jr $ra
###############################################################
