.data
	text: .asciiz "Escreva o tamanho do vetor: "
	err: .asciiz "Erro! Valor digitado deve ser maior que 0!\n"
	menu: .asciiz "\nEscreva os valores do seu vetor \n"
	time: .asciiz "\nTempo de execucao: "
	str: .asciiz "Digite um valor: "
	s: .asciiz "\nVetor desordenado:\n"
	space: .asciiz " "
	newLine: .asciiz "\n"
	so: .asciiz "\nVetor ordenado:\n"
.text

#AUTORES: Rafael Rodrigues Oliveira, Yuri de Oliveira Silva

j main

print:
	addi $t1, $zero, 0
	for: add $t2, $t1, $t1
	add $t2, $t2, $t2
	add $t2, $t2, $s1
	
	lw $t0, 0($t2)
	
	li $v0, 1
	move $a0, $t0
	syscall
	
	li $v0, 4
	la $a0, space 
	syscall
	
	addi $t1, $t1, 1
	bne $t1, $s0, for 
	
	jr $ra
	
quicksort:
	
	add $sp, $sp, -4
	sw $ra, 0($sp)
	
	
	add $t6, $t4, $t5 # somando esq e dir
	divu $t7, $t6, 2 # escolhendo o elemento do meio como pivo
	
	add $t2, $t7, $t7
	add $t2, $t2, $t2
	add $t2, $t2, $s1
	
	lw $t7, 0($t2)
	
	add $t8, $zero, $t4 # i
	add $t9, $zero, $t5 # j
	
	bgt $t8, $t9, endWhile1
	
	while1: 	   # i <= j
		add $t2, $t8, $t8
		add $t2, $t2, $t2
		add $t2, $t2, $s1
		
		lw $t0, 0($t2)
		
		bge $t0, $t7, endWhile2
		
		while2: 
			addi $t8, $t8, 1 # i++
			
			add $t2, $t8, $t8
			add $t2, $t2, $t2
			add $t2, $t2, $s1
		
			lw $t0, 0($t2)
			
		blt $t0, $t7, while2
		
		endWhile2:
		
		add $t2, $t9, $t9
		add $t2, $t2, $t2
		add $t2, $t2, $s1
		
		lw $t0, 0($t2)
		
		ble  $t0, $t7, endWhile3 
		
		while3: 
			subi $t9, $t9, 1 # j--
			
			add $t2, $t9, $t9
			add $t2, $t2, $t2
			add $t2, $t2, $s1
		
			lw $t0, 0($t2)
			
		bgt $t0, $t7, while3
		
		endWhile3:
		
		bgt $t8, $t9, endIf1
		
		#swap
		add $t2, $t8, $t8
		add $t2, $t2, $t2
		add $t2, $t2, $s1
		
		lw $t0, 0($t2)
		
		add $t1, $t9, $t9
		add $t1, $t1, $t1
		add $t1, $t1, $s1
		
		lw $t3, 0($t1)
		
		sw $t3, 0($t2)
		sw $t0, 0($t1)
			
		addi $t8, $t8, 1 # i++
		subi $t9, $t9, 1 # j--
		
		endIf1:
		
	ble $t8, $t9, while1
	
	endWhile1: 
	
	bge $t4, $t9, endIf2 # esq >= j
	add $sp, $sp, -20
	sw $t4, 16($sp)
	sw $t5, 12($sp)
	sw $t8, 8($sp)
	sw $t9, 4($sp)
	sw $t7, 0($sp)
	move $t5, $t9 # dir = j
	jal quicksort
	
	endIf2:
	
	bge $t8, $t5, endIf3 # i >= dir
	add $sp, $sp, -20
	sw $t4, 16($sp)
	sw $t5, 12($sp)
	sw $t8, 8($sp)
	sw $t9, 4($sp)
	sw $t7, 0($sp)
	move $t4, $t8 # esq = i
	jal quicksort
	
	endIf3: 
	
	lw $ra, 0($sp)
	lw $t7, 4($sp)
	lw $t9, 8($sp)
	lw $t8, 12($sp)
	lw $t5, 16($sp)
	lw $t4, 20($sp)
	add $sp, $sp, 24
	
	jr $ra
	
main:
	li $v0, 4
	la $a0, text #Escreva o tamanho do vetor: 
	syscall
	
	li $v0, 5 # Lendo do teclado
	syscall 
	
	move $s0, $v0 # Armazenando em um registrador 
	
	Loop: slt $t0, $s0, $zero # Comparando se o valor é válido
	
	bne $t0, $zero, Err # Se for menor ou igual a zero, vai para Err
	beq $s0, $zero, Err
	j Succ # Se for v�lido, continue
	
	Err: li $v0, 4
	la $a0, err #Erro! Valor digitado deve ser maior que 0!\n
	syscall
	
	la $a0, text #Escreva o tamanho do vetor: 
	syscall
	
	li $v0, 5 # Lendo do teclado novamente
	syscall 
	
	move $s0, $v0 # Armazenando em um registrador 
	
	j Loop 
	
	Succ: move $a0, $s0 # Colocando o valor lido no registrador de saída
	
	add $t1, $zero, $zero
	
	li $v0, 4
	la $a0, menu #\nEscreva os valores do seu vetor \n
	syscall
	
	addi $s1, $zero, 268501248
	
	For: add $t2, $t1, $t1
	add $t2, $t2, $t2
	add $t2, $t2, $s1
	
	li $v0, 4
	la $a0, str #Digite um valor: 
	syscall
	
	li $v0, 5 # Lendo do teclado
	syscall
	
	sw $v0, 0($t2) # Armazenando no vetor
	
	addi $t1, $t1, 1 # Somando 1 no 'i'
	bne $t1, $s0, For 

	li $v0, 4
	la $a0, s #\nVetor desordenado:\n
	syscall
	
	jal print
	
	la $a0, newLine 
	syscall
	
	addi $t4, $zero, 0 # esq
	subi $t5, $s0, 1 # dir 
	
	#Calculo do tempo de execucao / linhas 228 - 249
	li $v0, 30
	syscall
	move $s7, $a0
	
	jal quicksort
	
	li $v0, 30
    	syscall
    	move $s6, $a0
    	
    	li $v0, 4
	la $a0, time #\nTempo de execucao: 
	syscall
	
	li $v0, 1
	sub $a0, $s6, $s7
	syscall
	
	li $v0, 4
	la $a0, newLine 
	syscall
	
	li $v0, 4
	la $a0, so #\nVetor ordenado:\n
	syscall
	
	jal print
	
	
