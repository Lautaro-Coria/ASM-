#el programa imprime por la terminal el conte de las posi de memoria pares 
#cuyo contenido sea un numero par. SALIDA ESPERADA: 0X02

.data
vector: .byte 0x01,0x10,0x02,0xFF,0x33,0x90,0x55
finvector:
.text

main: 
    la a1, vector 
    la a2, finvector 
    mv t0, a1
    mv t3, a2
    
    loop:
        beq t0,t3, termina
        
        andi t4, t0, 1 
        bne t4, x0, avanzar 
        
        lb t1, 0(t0)
        andi t5, t1, 1 
        bne t5, x0, avanzar 
        
        mv a0, t1
        li a7, 34
        ecall 
        
        avanzar:
        addi t0, t0, 1 
        j loop
        
        termina: 
        li a7, 10 
        ecall 