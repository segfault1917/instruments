Win64 App
1tmp
Simplest WinApp. INCLUDE WINxxAX.INI (WITH .IF)
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0
1=4,O,$B\GORC /r,1
2=5,O,$A\FASM,2,5
3=5,O,$B\GoLink @$B\GFL.txt /entry start ,3
4=0,0,,5
5=
6=
7=0,0,"$E\x64\x64dbg",5
11=4,O,$B\GORC /r,1
12=3,O,$A\FASM,2,3
13=5,O,$B\GoLink @$B\GFL.txt /debug coff /entry start ,3
14=0,0,,5
15=
16=
17=0,0,"$E\x64\x64dbg",5
[MakeFiles]
0=1tmp.rap
1=1tmp.rc
2=1tmp.asm
3=1tmp.obj
4=1tmp.res
5=1tmp.exe
6=1tmp.def
7=1tmp.dll
8=1tmp.txt
9=1tmp.lib
10=1tmp.mak
11=1tmp.hla
[Resource]
[StringTable]
[Accel]
[VerInf]
[Group]
Group=Added files,Assembly,Resources,Misc,Modules
1=2
2=2
3=4
[*ENDDEF*]
[*BEGINTXT*]
1tmp.Asm
format PE64 GUI 5.0	;x64 format PE64 GUI 5.0 at 13150000h 
;format PE GUI 4.0	;x86 format PE GUI 4.0 at 13150000h 

entry Start

include 'win64ax.inc'		; you can simply switch between win32ax, win32wx, win64ax and win64wx here

include '1tmp.inc'

section '.code' code readable executable

Start:
  	sub rsp, 8				;x64 - Make stack dqword aligned 

  	invoke	MessageBox,NULL,"Hi! I'm the example program!",<invoke GetCommandLine>,MB_OK
	fastcall MyProc,NULL	;x64
	;stdcall MyProc,NULL	;x86	
	invoke	ExitProcess,0

	proc MyProc HWND	
	invoke MessageBox,[HWND],'Inside MyProc',pszMyProc,MB_OK
	;mov rax,0
	ret
	endp
;####################################################
;include '1tmp.inc';Можно инклуд не в начале, а здесь :)
;####################################################

section '.idata' import data readable writeable

  library 	kernel, 'KERNEL32.DLL',\
	  		user,   'USER32.DLL'

  ;Import  *.inc (short):		
  ;include 'api\kernel32.inc'
  ;include 'api\user32.inc'
			
  ;Import   Func Names (full):	
  import  	kernel,\
	  		GetCommandLine,'GetCommandLineA',\
	  		ExitProcess,	'ExitProcess'

  import  	user,\
	  		MessageBox,	  	'MessageBoxA'
	  		;MessageBox,	'MessageBoxW';для юникода (win32wx.inc, win64wx.inc)

;section '.rsrc' resource from '1tmp.res' data readable
;При ошибке "error: file not found" компелируем ресурсы:
;Main Menu-> Make -> Compile RC (Shift+F5).
[*ENDTXT*]
[*BEGINTXT*]
1tmp.Inc
section '.data' data readable writeable

IDD_			equ 1000

pszMyProc 		TCHAR "MyProc",0;TCHAR - совместимость x86 - x64
;hInstance		dd ?
;lpszTest		db "TEST!",0;если раскомментировать - увеличится размер файла (dd ? - неициализированные даннын добавяться)
[*ENDTXT*]
[*BEGINTXT*]
1tmp.Txt
Simplest WinApp. INCLUDE WINxxAX.INI (WITH .IF)

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

;Чтобы переключиться между x64(64bit) и x86(32bit): коментируем все строки  ;x64, раскоментируем все строки ;x86, меняем win64xx.inc на win32xx.inc
;-Макросы frame и endf вызываются в начале и в конце процедуры соответственно, при их использовани
;  память выделяется в начале процедуры и освобождается в конце.
; 
;-Использование регистра rbp не обязательно, и это можно исправить, достаточно в программе вставить следующие строки:
  prologue@proc equ static_rsp_prologue
  epilogue@proc equ static_rsp_epilogue
  close@proc equ static_rsp_close
  
;Они заставят использовать вместо rbp только rsp, и rbp тогда можно использовать в своих целях. ОБРАТИТЕ ВНИМАНИЕ:
;  ИСПОЛЬЗОВАТЬ ТЛЬКО RSP БУДУТ ПРОЦЕДУРЫ СТОЯЩИЕ ПОСЛЕ ЭТИХ СТРОК
;   В ЭТОМ РЕЖИМЕ НЕ НУЖНО ИСПОЛЬЗОВАТЬ frame и endf
;Чтобы Вернуть обратно rbp нужно вставить строки:
  prologue@proc equ prologuedef
  epilogue@proc equ epiloguedef
  close@proc equ

;=========================================================================================================================
; The proc macro for 64-bit Windows has the same syntax and features as 32-bit one (though stdcall and c options are of no use in its case). 
; It should be noted however that in the calling convention used in 64-bit Windows 
; first four parameters are passed in registers (RCX, RDX, R8 and R9), and therefore, even though there is a space reserved 
; for them at the stack and it is labelled with name provided in the procedure definition, those four parameters 
; will not initially reside there. They should be accessed by directly reading the registers. 
; But if those registers are needed to be used for some other purpose, it is recommended to store the value of such 
; parameter into the memory cell reserved for it. The beginning of such procedure may look like:
  proc WindowProc hwnd,wmsg,wparam,lparam
    mov [hwnd],rcx
    mov [wmsg],rdx
    mov [wparam],r8
    mov [lparam],r9
    ; now registers can be used for other purpose
    ; and parameters can still be accessed later
;=========================================================================================================================
;-Важная особенность:
; Если вы объявили процедуру, но ни разу не вызывали, то её 
; код не будет добавлен в исполняемый файл! Это позволяет 
; создать свою библиотеку полезных процедур, сохранить их 
; в отдельном файле и добавлять во все проекты, где они нужны. 
; При этом в исполняемом файле окажутся только те процедуры, 
; которые использует ваша программа.
[*ENDTXT*]
[*ENDPRO*]
