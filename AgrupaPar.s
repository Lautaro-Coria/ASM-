.data 
vector: .word 120, 43, 123456789,12345678, -2, 100
finvec: 
.text 
    la a0, vector
    la a1, finvec
    jal x1, AgrupaPar 
    li a7, 10 
    ecall 
AgrupaPar: 
        mv t0, a0 #vector
        mv t1, a1 #finvector
        mv t5, a7 #resguardo el valor de a7. 
    
        loop:
            beq t0, a1, termina
            
            lw t2, 0(t0) 
            andi t3, t2, 1 #aislar el bit 0: 0 --> par, 1 --> impar 
            bne t3, x0, avanzar #si no es 0 ( es impar), no imprime y avanza.
    
            mv a0, t2
            li a7, 1 
            ecall 
            
            li a0, 44 
            li a7, 11 
            ecall     
            
        avanzar:
            addi t0, t0, 4 
            j loop 
    
        termina:
        mv a7, a5 #restaurar a7
        ret 