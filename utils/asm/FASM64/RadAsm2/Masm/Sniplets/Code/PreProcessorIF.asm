.586
.model flat,stdcall
option casemap:none

   include windows.inc
   include user32.inc
   include kernel32.inc
   
   includelib user32.lib
   includelib kernel32.lib


WinMain proto :DWORD,:DWORD,:DWORD,:DWORD

DEMO_VER	EQU FALSE;
DEBUG_VER	EQU TRUE;усли 1 (true), то ассемблим вместе с отладочными вызовами MessageBox
;DEBUG_VER	EQU FALSE;усли 0 (false), то ассемблим без с отладочных вызовов MessageBox
.data
   TestBg db "Test Begin!",0
   Debug db "DEBUG",0
   DebugNotDemo db "DEBUG_NOT_EQUAL_DEMO",0
.code
; ---------------------------------------------------------------------------
start:
	invoke MessageBox,NULL,addr TestBg,  addr TestBg,MB_OK

		if DEBUG_VER;подразумевается истина, т.е. DEBUG_VER != 0 (или,в нашем случае DEBUG_VER	EQU TRUE)
					;можно здесь использовать условия, вычисляемые с пом-ю EQ,GE,GT,LE,LT,NE
		invoke MessageBox,NULL,addr Debug,  addr Debug,MB_OK
		endif
	
	
		if DEBUG_VER NE DEMO_VER;подразумевается истина, т.е. DEBUG_VER != 0 (или,в нашем случае DEBUG_VER	EQU TRUE)
					;можно здесь использовать условия, вычисляемые с пом-ю EQ,GE,GT,LE,LT,NE
		invoke MessageBox,NULL,addr DebugNotDemo,  addr DebugNotDemo,MB_OK
		endif
	
	invoke ExitProcess,eax
end start
