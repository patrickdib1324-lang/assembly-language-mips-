.data
msg1: .asciiz "Enter a string (max 20): "
msg2: .asciiz "Enter a character: "
msg3: .asciiz "Number of occurrences: "
str:  .space 21
char: .space 2

.text
main:

# print message for string
li $v0,4
la $a0,msg1
syscall

# read string
li $v0,8
la $a0,str
li $a1,21
syscall

# print message for char
li $v0,4
la $a0,msg2
syscall

# read character
li $v0,12
syscall
move $t0,$v0      # character C

la $t1,str        # pointer to string
li $t2,0          # counter = 0

loop:
lb $t3,0($t1)     # load char from string
beq $t3,$zero,end # end if string finished

beq $t3,$t0,add1  # if equal increase counter
j next

add1:
addi $t2,$t2,1

next:
addi $t1,$t1,1
j loop

end:

# print result message
li $v0,4
la $a0,msg3
syscall

# print counter
li $v0,1
move $a0,$t2
syscall

li $v0,10
syscall