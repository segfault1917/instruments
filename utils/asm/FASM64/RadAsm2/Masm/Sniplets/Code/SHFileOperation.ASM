.386
.model flat, stdcall
option casemap:none
include \masm32\include\windows.inc
include \masm32\include\kernel32.inc
include \masm32\include\user32.inc
include \masm32\include\shell32.inc
include \masm32\include\MASM32.inc

includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.lib
includelib \masm32\lib\shell32.lib
includelib \masm32\lib\MASM32.lib

ZeroMemory 	PROTO :DWORD,:DWORD

.data
MsgCaption      db "Iczelion's tutorial no.2",0
MsgBoxText      db "Win32 Assembly is Great!",0

.data?
shfileop_struct SHFILEOPSTRUCT <>;.data - ?

.code
start:


jmp @F
wc1 db 'C:\5\*.*',0,0	;wild cards - 0,0 !!!!!

@@:
	
	invoke ZeroMemory, addr shfileop_struct, sizeof shfileop_struct
	mov shfileop_struct.wFunc,FO_DELETE
	
	lea eax,wc1
	mov shfileop_struct.pFrom,eax;file names
	
	mov shfileop_struct.fFlags, FOF_SILENT or FOF_NOCONFIRMATION;
	
invoke SHFileOperation, addr shfileop_struct


	invoke MessageBox, NULL,addr MsgBoxText, addr MsgCaption,MB_ICONINFORMATION or MB_OK
	invoke ExitProcess,NULL
	
ZeroMemory proc uses edi lpMem, Len: DWORD
    cld
    mov     edi, lpMem
    mov     ecx, Len
    push    ecx    
    shr     ecx, 2
    xor     eax, eax
    rep stosd
    pop    ecx
    and     ecx, 3
    rep stosb
    ret
    nop
         ret
    nop
    ret
ZeroMemory endp	
end start
