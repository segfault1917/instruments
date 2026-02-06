   jmp @F
	szTitleO   db "Open A File",0
	szFilterO  db "All files",0,"*.*",0,0
   @@:
;===============================================================================
   @@:
	mov [edi], eax
    	add edi, 4
    	inc eax
    	cmp eax, ecx
   jne @B
