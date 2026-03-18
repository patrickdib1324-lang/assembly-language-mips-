.data
table1: .space 80
table2: .space 80
prompt1: .asciiz "enter a positive integer: "
prompt2:.asciiz "table 1:"
prompt3:.asciiz "table 2:"
space: .asciiz " "
newline: .asciiz "\n"

.text
.globl main
main:

li $t0,20            # number of elements
li $t1,0             # counter

la $t2,table1        # pointer to table1

# -------- INPUT LOOP --------
input_loop:
beq $t1,$t0,reverse_start

li $v0,4
la $a0,prompt1
syscall

li $v0,5
syscall

blez $v0,input_loop

sw $v0,0($t2)

addi $t2,$t2,4
addi $t1,$t1,1

j input_loop


# -------- REVERSE --------
reverse_start:

addi $t2,$t2,-4      # point to last element
la $t3,table2

li $t1,0

reverse_loop:
beq $t1,$t0,print_table1

lw $t5,0($t2)
sw $t5,0($t3)

addi $t3,$t3,4
addi $t2,$t2,-4
addi $t1,$t1,1

j reverse_loop


# -------- PRINT TABLE1 --------
print_table1:
li $v0,4
la $a0,prompt2
syscall
la $t2,table1
li $t1,0

print1_loop:
beq $t1,$t0,print_table2

lw $a0,0($t2)
li $v0,1
syscall

li $v0,4
la $a0,space
syscall

addi $t2,$t2,4
addi $t1,$t1,1

j print1_loop

# -------- PRINT TABLE2 --------
print_table2:

li $v0,4
la $a0,newline
syscall

li $v0,4
la $a0,prompt3
syscall

la $t3,table2
li $t1,0

print2_loop:
beq $t1,$t0,end

lw $a0,0($t3)
li $v0,1
syscall

li $v0,4
la $a0,space
syscall

addi $t3,$t3,4
addi $t1,$t1,1

j print2_loop


end:
li $v0,10
syscall









