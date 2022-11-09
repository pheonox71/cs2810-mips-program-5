#author:
#desc
#date

.data
hello_main: .asciiz "Hello from Maine"
hello_func: .asciiz "hello from func"




.text

	la $a0, hello_main
	jal printString
	jal printNewLine
	jal Hello
	jal printNewLine
	jal printArray
	
	li $v0, 10
	syscall 


Hello:
	#save registers to stack
	subi $sp, $sp, 36 #one register reserved
	sw $ra, 32($sp)
	sw $s0, 28($sp)
	sw $s1, 24($sp)
	sw $s2, 20($sp)
	sw $s3, 16($sp)
	sw $s4, 12($sp)
	sw $s5, 8($sp)
	sw $s7, 4($sp)
	#push to stack return address
	
	
	
	
	la $a0, hello_func
	jal printString

End_hello: 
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
 
 

















###########################################################################################################################################################################################
.include "utilities.asm"