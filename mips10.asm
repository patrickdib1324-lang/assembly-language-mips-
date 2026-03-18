.data
prompt1:.asciiz "enter a nb x:"
prompt2:.asciiz "the value of 2 power x is:"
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
loop:
beq $t0,1,end
mul $t1,$t1,2
subi $t0,$t0,1
j loop

end:
li $v0,4
la $a0,prompt2
syscall

li $v0,1
move $a0,$t1
syscall

li $v0,10
syscall




