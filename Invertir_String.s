.data
frase: .string "YVAN EHT NIOJ"

.text
    la a1, frase
    jal reverseStr
    
    mv a0, a1
    li a7, 4 
    ecall 
    li a7, 10
    ecall
    nop

reverseStr:
    mv t3, x1              
    jal StrLen
    mv x1, t3
    
    beq a0, x0, fin_inv 
    mv t0, a1              
    add t1, a1, a0
    addi t1, t1, -1        

inv_loop:
    bge t0, t1, fin_inv

    lb t2, 0(t0)
    lb t4, 0(t1)

    sb t4, 0(t0)
    sb t2, 0(t1)

    addi t0, t0, 1
    addi t1, t1, -1
    j inv_loop         

fin_inv:
    ret

StrLen:
    mv t0, a1
    li t2, 0

loop:
    lb t1, 0(t0)
    beq t1, x0, termina
    addi t2, t2, 1
    addi t0, t0, 1
    j loop

termina:
    mv a0, t2          
    ret