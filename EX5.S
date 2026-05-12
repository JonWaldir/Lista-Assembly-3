.data
	msg1:.asciiz"Digite A: "
	msg2:.asciiz"Digite B: "
	msg3:.asciiz"Digite C: "
	duass:.asciiz"DUAS RAIZES REAIS"
	umas:.asciiz"UMA RAIZ REAL"
	nenhuma:.asciiz"NAO EXISTEM RAIZES REAIS"
	
.text
main:
	li $v0 ,4 
	la $a0, msg1
	syscall
	
	li $v0,5
	syscall
	add $t0,$v0,0 #to = A
	
	li $v0 ,4 
	la $a0, msg2
	syscall
	
	li $v0,5
	syscall
	add $t1,$v0,0 #t1 = B
	
	li $v0 ,4 
	la $a0, msg3
	syscall
	
	li $v0,5
	syscall
	add $t2,$v0,0 #t2 = C
	
	mul $t1,$t1,$t1 # t1= b b²
	mul $t0,$t0,4 #4A
	mul $t3,$t1,$t2 #4ac
	sub $t4,$t2,$t3 #b²-4ac 
	#t4 e o delta
	
	blt $t4, 0 ,nenhum
	ble $t4, 0, uma
	j duas
nenhum:
	li $v0,4
	la $a0,nenhuma
	syscall
	j final
uma:
	li $v0, 4
	la $a0, umas
	syscall
	j final
duas:
	li $v0 , 4
	la $a0, duass
	syscall
final:
	