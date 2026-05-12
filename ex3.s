.data
	msg1: .asciiz"Digite o seu ano de nascimento: "
	msg2: .asciiz" Digite o mes de nascimento: "
	msg3: .asciiz"Digite o seu ano atual: "
	msg4: .asciiz" Digite o mes atual: "
	msg5: .asciiz"total de meses de vida: "
	
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall
	
	li $v0 , 5
	syscall
	add $t0, $v0,0 #t0 e o ano de nascimento
	
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0 , 5
	syscall
	add $t1, $v0,0 # e o mes de nascimento
	
	li $v0, 4
	la $a0, msg3
	syscall
	
	li $v0 , 5
	syscall
	add $t2, $v0,0 #t2 e o ano atual
	
	li $v0, 4
	la $a0, msg4
	syscall
	
	li $v0 , 5
	syscall
	add $t3, $v0,0 # t3 e o mes atual
	
	sub $t4 , $t2, $t0 # t4 e o ano de atual-nas
	mul $t4, $t4, 12 # t4 e o numero de meses em ano
	
	# 1. Converter nascimento para meses totais: (ano * 12) + mes
    mul $t4, $t0, 12
    add $t4, $t4, $t1
    
    # 2. Converter data atual para meses totais: (ano * 12) + mes
    mul $t5, $t2, 12
    add $t5, $t5, $t3
    
    # 3. Subtração final: Total Atual - Total Nascimento
    sub $t6, $t5, $t4

    # --- Exibição ---
    li $v0, 4
    la $a0, msg5
    syscall
    
    li $v0, 1
    move $a0, $t6
    syscall

	
	