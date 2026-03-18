.data
prompt1:.asciiz "enter a integer n:"
prompt2:.asciiz "this number is impair"
prompt3:.asciiz "this number is pair"
.text
.globl main
main:
li $v0,4
la $a0,prompt1
syscall

li $v0,5
syscall
move $t0,$v0

li $t1,2
div $t0,$t1
mfhi $t2
beq $t2,$zero,is_pair
li $v0,4
la $a0,prompt2
syscall

is_pair:
li $v0,4
la $a0,prompt3
syscall 

li $v0,10
syscall


