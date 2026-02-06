.386
.model flat, stdcall
option casemap:none

include windows.inc
include kernel32.inc
include user32.inc
includelib user32.lib
includelib kernel32.lib

;.data убираем секцию из *.exe

.code
start:

jmp @F
MsgCaption      db "Smallest Prog",0
MsgBoxText      db "Win32 Assembly is Great!",0
@@:
	invoke MessageBox, NULL,addr MsgBoxText, addr MsgCaption, MB_OK
	invoke ExitProcess,NULL
	
end start
