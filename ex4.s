.data

	msg1: .asciiz"Digite o seu salario atual: "
	msg2: .asciiz"Apos o aumento de 25% o seu novo salario e: "
	
.text
main:
	li $v0,4
	la $a0, msg1
	syscall
	
	li $v0,5
	syscall
	add $t0, $v0,0
	li $t3,25
	mul $t1, $t0,$t3
	li $t4,100
	
	div $t2, $t1,$t4 #aumento
	add $t0,$t0,$t2
	
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1
	add $a0, $t0,0
	syscall
	