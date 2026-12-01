.data 
cadena1: .string "Hola Mundo!"
cadena2: .string "Inserte cadena de texto"
cadena3: .string "Hola Mundo!" 
cadena4: .string "Hola Mundo! mas largo"
.text 
li a7, 1  
la a4, cadena1
la a5, cadena2
jal strCmp 
ecall 
la a5, cadena3
jal strCmp 
ecall 
la a5, cadena4
jal strCmp  
ecall 
li a7, 10 
ecall 
nop

strCmp:
    mv t0, a4 
    mv t1, a5 
    loop: 
    lbu t3, 0(t0)
    lbu t2, 0(t1)
    bne t3, t2, diferentes
    beq t3, x0, iguales
    avanzar: 
    addi t0, t0, 1
    addi t1, t1, 1 
    j loop
    
    diferentes: 
    li a0, -1 
    ret
    
    iguales: 
    li a0, 0 
    ret
    
    
    
