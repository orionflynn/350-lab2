.section .text

.globl lab02d

lab02d: ADD X0, X0, #1000
		ADRP X1, myvalue
		ADD X1, X1, :lo12:myvalue
		STUR X0, [X1]
		MOV X0,X1
		LDUR X2, [X1]

nomodify:
   	     BR X30

.section       .data
myvalue: .word 0
