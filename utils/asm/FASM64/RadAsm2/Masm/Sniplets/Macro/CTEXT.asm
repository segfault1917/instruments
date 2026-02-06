;invoke MessageBox,NULL,CTEXT("Test!",13,10,"Number ONE"),CTEXT("Test!"),MB_OK


CTEXT MACRO y:VARARG 
LOCAL sym, dummy 
dummy EQU $	;; MASM error fix 
CONST segment 
IFIDNI <y>,<> 
sym db 0 
ELSE 
sym db y,0 
ENDIF 
CONST ends 
EXITM <OFFSET sym> 
ENDM

