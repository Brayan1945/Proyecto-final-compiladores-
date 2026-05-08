.model small
.stack
.data 
     EDAD dw 1,0
     H dw 1,0
     x dw 1,0
.code
INICIO: MOV AX, @DATA
        MOV DS, AX
        MOV ES, AX

;=============================
INT EDAD = 34 * 8 + 5 * 0.125 ;
;=============================
MOV AX,34
MOV BX,8
MUL BX
MOV BX,5
MOV CX,0.125
MUL CX
ADD AX,BX

;=============================
INT H = 7 - 3 * 0.125 + 5 ;
;=============================
MOV AX,3
MOV BX,0.125
MUL BX
MOV BX,7
SUB AX,BX,AX
MOV BX,5
ADD AX,BX


;=============================
int x = 5 * 0.5 ;
;=============================
MOV AX,5
MOV BX,0.5
MUL BX


;=============================
EDAD = 10 + 4 * 5 ;
;=============================
MOV AX,4
MOV BX,5
MUL BX
MOV BX,10
ADD AX,BX,AX

FIN: MOV AX,4C00H
     INT 21H
     END
