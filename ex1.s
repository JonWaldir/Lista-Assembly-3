.data
	msg1: .asciiz "Digite um valor em dolares: "
   	msg2: .asciiz "Valor em reais (cotacao 5.0): "

	
.text
main:
	li $v0, 4
	la $a0 , msg1
	syscall
	
	li $v0,5
	syscall
	add $t0,$v0,0
	
	li $v0,4
	la $a0 ,msg2
	syscall
	
	mul $t1 , $t0,5
	li $v0,1
	add $a0,$t1,0
	syscall	