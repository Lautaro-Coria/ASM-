#Te daban un vector de números de 16 bits unsigned y tenias que printear el mas grande
#Los números eran: 100,300,4000,35000,500,0

.data 
vector: .half 100,300,4000,35000,500,0
.text
la a1, vector
mv t0, a1  
buscarGrande:
    lbu t2, 0(t0) #t2 es el mayor actual
    addi t0, t0, 2 
 
    loop: 
    lhu t1, 0(t0)
    beq t1, x0, termina
    bgtu t1, t2, nuevo_mayor
    j avanzar 
    
    nuevo_mayor: 
    mv t2, t1 
    
    avanzar: 
    addi t0,t0,2 
    j loop
    
    termina:
    mv a0, t2
    li a7, 1
    ecall 
    li a7, 10 
    ecall









