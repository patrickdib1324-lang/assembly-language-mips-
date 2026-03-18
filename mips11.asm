.data
prompt1:.asciiz "enter your first number:"
prompt2:.asciiz "enter your sedond one:"
prompt3:.asciiz "the quotient is:"
.text
.globl main
main:
li $v0,4
la $a0,prompt1
syscall

li $v0,5
syscall
move $t0,$v0

li $v0,4
la $a0,prompt2
syscall

li $v0,5
syscall
move $t1,$v0

li $t2,0
quotient:
blt $t0,$t1,end
sub $t0,$t0,$t1
addi $t2,$t2,1
j quotient

end:
li $v0,4
la $a0,prompt3
syscall

li $v0,1
move $a0,$t2
syscall


