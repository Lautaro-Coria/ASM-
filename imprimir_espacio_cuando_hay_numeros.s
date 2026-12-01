#corregirNumero

.data 
texto:.string "H0L4 muN80" 
.text 
li a7, 4 
la a0, texto 
jal x1, corregirN
ecall 
li a7, 10 
ecall 

corregirN: 
addi t0, x1, 0 
mv t1, a0 
li t2, 48
li t3, 57

loop: 
lbu t4, 0(t1)
beq t4, x0, termina
blt t4, t2, no_es_un_numero
bgt t4, t3, no_es_un_numero

j imprime_espacio

no_es_un_numero: 
mv a0, t4
li a7, 11 
ecall 
addi t1, t1, 1 
j loop

imprime_espacio: 
li a0, 32 
li a7, 11 
ecall 
addi t1, t1, 1 
j loop

termina: 
addi x1, t0, 0
ret