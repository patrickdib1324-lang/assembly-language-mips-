.data
array:.space 800
prompt1:.asciiz "enter a positive integer:"
prompt2:.asciiz "the summation of the even elements equal to:"
.text
.globl main
main:
la $t0,array
li $t3,0
li $t4,200
li $t5,0
li $t6,2
loop:
beq $t5,$t4,end
li $v0,4
la $a0,prompt1
syscall

li $v0,5
syscall
blez $v0,loop
sw $v0,0($t0)
addi $t0,$t0,4

div $v0,$t6
mfhi $t2
beq $t2,$zero,is_even
addi $t5,$t5,1
j loop

is_even:
addu $t3,$t3,$v0
addi $t5,$t5,1
j loop

end:
li $v0,4
la $a0,prompt2
syscall

li $v0,1
move $a0,$t3
syscall

li $v0,10
syscall

