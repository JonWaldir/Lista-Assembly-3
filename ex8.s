.data
	msg1:.asciiz"Digite o valor da sua compra (1000,00 - 9999,99): "
	msg2:.asciiz"Digite o valor das parcelas(100 - 500): "
	msg3:.asciiz"O total de parcelas e: "
	
.text
main:
compra:
	li $v0,4
	la $a0, msg1
	syscall
	li $v0, 5 
	syscall
	add $t0,$v0,0
	blt $t0,1001,compra
	bgt $t0,9998, compra
	j parcela
	
parcela:
	li $v0,4
	la $a0, msg2
	syscall
	li $v0, 5 
	syscall
	add $t1,$v0,0
	blt $t1,101,parcela
	bgt $t1,499,parcela
	j quantidade
quantidade:
	
	div $t2,$t0,$t1 #t2 sao o numero de parcelas inteiras
	rem $t3,$t0,$t1 #t3 e o resto da divisao do valor pelas parcelas
	
	bgt $t3, 0,soma1
	j final
soma1:
	add $t2, $t2,1
	j final
final:
	li $v0, 4
	la $a0, msg3
	syscall
	
	li $v0,1
	add $a0,$t2,0
	syscall
	
	