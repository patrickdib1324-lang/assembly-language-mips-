.data
Array: .space 40

msg1: .asciiz "Enter a positive integer: "
msg2: .asciiz "\nThe max is "
msg3: .asciiz " it appears "
msg4: .asciiz " time(s)"

.text
.globl main

main:

# t0 = index
# t1 = array address
# t2 = max
# t3 = occurrences
# t4 = total numbers (10)

li $t0,0
li $t3,1
li $t4,10
la $t1,Array

# -------- FIRST NUMBER --------

li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall

sw $v0,0($t1)      # store A[0]
move $t2,$v0       # max = first number

addi $t0,$t0,1
addi $t1,$t1,4

# -------- LOOP --------

Loop:

beq $t0,$t4,Print

li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall

sw $v0,0($t1)

bgt $v0,$t2,NewMax
beq $v0,$t2,Equal
j Continue

NewMax:
move $t2,$v0
li $t3,1
j Continue

Equal:
addi $t3,$t3,1

Continue:
addi $t1,$t1,4
addi $t0,$t0,1
j Loop

# -------- PRINT --------

Print:

li $v0,4
la $a0,msg2
syscall

li $v0,1
move $a0,$t2
syscall

li $v0,4
la $a0,msg3
syscall

li $v0,1
move $a0,$t3
syscall

li $v0,4
la $a0,msg4
syscall

li $v0,10
syscall