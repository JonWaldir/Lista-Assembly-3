.data
	msg1:.asciiz"Digite um numero entre (100 - 999): "
	centena:.asciiz"\nCentena: "
	dezena:.asciiz"\nDezena: "
	unidade:.asciiz"\nUnidade: "
.text
main:
volta:
	li $v0, 4
	la $a0, msg1
	syscall
	
	li $v0, 5
	syscall
	add $t0,$v0,0
	# Validação: se < 100 OU > 999, volta
   	blt $t0, 100, volta
    	bgt $t0, 999, volta
    	j segue
	
segue: 
	#centenas t3
	div $t3,$t0,100
	rem $t0,$t0,100
	
	#dezenas
	div $t2,$t0,10
	rem $t0,$t0,10
	#unidades
	add $t1,$t0,0
	j final
final:
	li $v0,4
	la $a0,centena
	syscall
	li $v0,1
	add $a0, $t3,0
	syscall
	
	li $v0,4
	la $a0,dezena
	syscall
	li $v0,1
	add $a0, $t2,0
	syscall
	
	li $v0,4
	la $a0,unidade
	syscall
	li $v0,1
	add $a0, $t1,0
	syscall
	
	
