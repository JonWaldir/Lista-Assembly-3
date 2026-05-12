.data
	msg1: .asciiz"numero A: "
	msg2: .asciiz"numero B: "
	msg3: .asciiz"\nApos a troca 'A = B'  A=: "  
	msg4: .asciiz"\nApos a troca 'B = A' B= : "
.text
main:
	li $v0 , 4
	la $a0 , msg1
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, 0 # t0 e o A
	
	li $v0 , 4
	la $a0 , msg2
	syscall
	
	li $v0, 5
	syscall
	add $t1, $v0, 0 # t1 e o B
	
	add $t2 , $t1,0 # t2 auxilar guarda B
	add $t1,$t0,0 # novo B = A
	add $t0, $t2,0 # novo A = B
	
	li $v0, 4
	la $a0, msg3
	syscall
	
	li $v0 , 1
	add $a0, $t0,0
	syscall
	
	li $v0, 4
	la $a0, msg4
	syscall
	
	li $v0 , 1
	add $a0, $t1,0
	syscall
	
	