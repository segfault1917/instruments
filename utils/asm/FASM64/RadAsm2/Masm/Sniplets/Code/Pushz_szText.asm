      szText MACRO Name, Text:VARARG
        LOCAL lbl
          jmp lbl
            Name db Text,0
          lbl:
        ENDM
;CODE:--------------------------
	.elseif wParam == 58
 	szText tbMsg8,"WM_COMMAND ID 58"
 	invoke MessageBox,hWin,ADDR tbMsg8,ADDR szDisplayName,MB_OK
;=======================================================================
     pushz MACRO szText:VARARG
       LOCAL nexti
         call nexti
         db szText,00h
         nexti:
       ENDM
;CODE:--------------------------
	pushz"\"
	push offset maxString
	call lstrcat;The lstrcat function appends one string to another.
;CODE:--------------------------
   jmp @F
	szTitleO   db "Open A File",0
	szFilterO  db "All files",0,"*.*",0,0
   @@:
	invoke MessageBox,hWin,ADDR szFilterO,ADDR szTitleO,MB_OK