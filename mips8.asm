.data
prompt1:.asciiz "enter an integer:"
prompt2:.asciiz "the factorial of this number is:"
.text
.globl main
main:
li $v0,4
la $a0,prompt1
syscall

li $v0,5
syscall
move $t0,$v0

move $t2,$t0
beq $t2,$zero,is_zero

li $t1,1

move $t4,$t0
fact:
beq $t4,$t1,exit
subi $t4,$t4,1
mul $t0,$t0,$t4
j fact

is_zero:
li $v0,4
la $a0,prompt2
syscall
li $v0,1
li $t2,1
move $a0,$t2
syscall
li $v0,10
syscall

exit:
li $v0,4
la $a0,prompt2
syscall
li $v0,1
move $a0,$t0
syscall 
li $v0,10
syscall

#look to chap4 last slide its more clean code
