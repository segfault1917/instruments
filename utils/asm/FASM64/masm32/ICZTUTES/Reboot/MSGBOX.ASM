.386
.model flat, stdcall
option casemap:none
include \masm32\include\windows.inc
include \masm32\include\kernel32.inc
include \masm32\include\user32.inc
includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.lib

.data
MsgCaption      db "Error: 346B8C45!",0
MsgBoxText      db "An error occurred. The file is corrupted!",0

.code
start:
	invoke MessageBox, NULL,addr MsgBoxText, addr MsgCaption,MB_ICONERROR or MB_OK
	invoke send,MsgCaption,,,
	invoke ExitProcess,NULL

end start
