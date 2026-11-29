#El programa debe buscar en el
#vector vector el valor mínimo sabiendo que los elementos almacenados son de 32 bits
#signados. Imprima el valor encontrado en la consola. Salida esperada: -30

.data
vector: .word 3,4,100,-20,50,100,1000,-30,20,100,50,4,-30,3,100
finvector:
.text
    la a1, vector 
    la a2, finvector 
    mv t0, a1 
    mv t1, a2

buscarMin: 
    lw t3, 0(t0)
    addi t0, t0, 4
                         
    loop:
    beq t0, t1, termina
    
    lw t4, 0(t0)
    blt t4, t3, actualizar_Menor

    j avanzar
        
    actualizar_Menor:
    mv t3, t4  
    
    avanzar: 
    addi t0, t0, 4 
    j loop

    termina: 
    mv a0, t3
    li a7, 1 
    ecall 
    li a7, 10 
    ecall


