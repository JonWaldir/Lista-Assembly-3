.data
	msg1:.asciiz"Digite n1: "
	msg2:.asciiz"Digite n2: "
	iguais:.asciiz"Sao iguais"
	diferentes:.asciiz"\nSao diferentes e ordenados sao: "
	virgula:.asciiz" e "
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall
	
	li $v0, 5
	syscall
	add $t0,$v0,0
	
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 5
	syscall
	add $t1,$v0,0
	
	beq $t0,$t1, igual
	j diferente
igual:
	li $v0, 4
	la $a0, iguais
	syscall
	j end
diferente:
	bgt $t0,$t1,t0maior
	j t1maior
	t0maior:
	add $t3,$t0,0
	add $t2,$t1,0
	j final
	
	t1maior:
	add $t3,$t1,0
	add $t2,$t0,0
	j final

	
								
final:
	li $v0,4
	la $a0,diferentes
	syscall
	
	li $v0, 1
	add $a0, $t2,0
	syscall
	
	li $v0,4
	la $a0,virgula
	syscall
	
	li $v0,1
	add $a0, $t3,0
	syscall
end:
	
