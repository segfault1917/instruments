Win64 DLL
tmp
DLL INCLUDE WIN64AX.INI (WITH .IF)
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=1,1,0,0,0,1,1,0,0,0,0,0,0,0,0,0
1=4,O,$B\GORC /r /f,1
2=7,O,$A\FASM,2,7
3=
4=0,0,,5
;4=0,0,,5
5=
6=
7=0,0,"$E\x64\x64dbg",7
11=4,O,$B\GORC /r /f,1
12=7,O,$A\FASM,2,7
13=
14=0,0,,5
;14=0,0,,5
15=
16=
17=0,0,"$E\x64\x64dbg",7
[MakeFiles]
0=tmp.rap
1=tmp.rc
2=tmp.asm
3=tmp.obj
4=tmp.res
5=tmp.exe
6=tmp.def
7=tmp.dll
8=tmp.txt
9=tmp.lib
10=tmp.mak
11=tmp.hla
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
tmp.Asm
format PE64 GUI DLL;format PE64 GUI 5.0 DLL
entry DllMain
 
include 'win64ax.inc'
 
include 'tmp.inc' 
;--------------------------------------------------------------------
section '.code' code readable executable
 
proc DllMain hinstDLL, fdwReason, lpvReserved
;hinstDLL equ rcx
;fdwReason equ rdx
;lpvReserved equ r8
;But if those registers are needed to be used for some other purpose:
    mov [hinstDLL],rcx
    mov [fdwReason],rdx
    mov [lpvReserved],r8
; now registers can be used for other purpose
; and parameters can still be accessed later
.if [fdwReason]=DLL_PROCESS_ATTACH
	invoke MessageBox, 0, "DllMain - DLL_PROCESS_ATTACH", "tmp.dll",MB_ICONASTERISK + MB_OK
.elseif [fdwReason]=DLL_THREAD_ATTACH
.elseif [fdwReason]=DLL_PROCESS_DETACH
.elseif [fdwReason]=DLL_THREAD_DETACH
.endif
mov eax, TRUE
ret
endp

proc MyDllProc

invoke MessageBox, 0, title, "tmp.dll",MB_ICONASTERISK + MB_OK
ret
endp
;-------------------------------------------------------------------- 
section '.data' data readable writeable

title db "MyDllProc!", 0 
;--------------------------------------------------------------------
section '.idata' import data readable writeable
 
library\
user, 'USER32.DLL'
 
import user,\
MessageBox, 'MessageBoxA'

;--------------------------------------------------------------------
section '.edata' export data readable
 
export 'tmp.dll',\
MyDllProc, 'MyDllProc'
 
;--------------------------Обязательно------------------------
data fixups
end data
[*ENDTXT*]
[*BEGINTXT*]
tmp.Inc
[*ENDTXT*]
[*BEGINTXT*]
tmp.Txt
DLL INCLUDE WIN64AX.INI (WITH .IF)

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

;У FASM (даже вот в том дистрибутиве что на оф.сайте на сегодня есть) кривые примеры .dll в \examples.
;Причём это я уже 3 раз сталкиваюсь с проблемами которые как потом обнаруживаю - из-за ошибок в примерах и в инклюдах у FASM…
;Секции .reloc вообще не должно быть.
;В конце секции .text (для dll) надо вставить две строчки:
data fixups
end data
;и теперь dll работает как в winxp/win7, так и в win8.
;причём всё это актуально и для 32битной винды и для 64битной.
;--------------------------Обязательно------------------------
;section '.reloc' fixups data discardable !!! секции '.reloc' быть не должно!!!
;-------------------------------------------------------------

;-----------------------EXE for DLLx64 RUN SRC----------------------------->
format PE64 GUI;x64 format PE64 GUI 5.0 at 13150000h 
entry Start

include 'win64ax.inc';you can simply switch between win32ax, win32wx, win64ax and win64wx here

section '.code' code readable executable

Start:
  	sub rsp, 8				;x64 - Make stack dqword aligned 

	;fastcall MyDllProc,NULL	;x64
	invoke MyDllProc		
  	invoke	MessageBox,NULL,"Hi! MyDllProc from DLL is runing!",<invoke GetCommandLine>,MB_OK	
	invoke	ExitProcess,0	

	;proc MyDllProc HWND
	;Можно закоментировать import  	tmp ...
	;invoke LoadLibrary,'tmp.dll'
	;mov rax,0
	;ret
	;endp

section '.idata' import data readable writeable

  library 	kernel, 	'KERNEL32.DLL',\
	  		user,   	'USER32.DLL',\
	  		tmp,   		'tmp.dll'

  ;Import  *.inc (short):		
  ;include 'api\kernel32.inc'
  ;include 'api\user32.inc'
			
  ;Import   Func Names (full):	
  import  	kernel,\
	  		GetCommandLine,'GetCommandLineA',\
			LoadLibrary,	'LoadLibraryA',\
	  		ExitProcess,	'ExitProcess'

  import  	user,\
	  		MessageBox,	  	'MessageBoxA'
	  		;MessageBox,	'MessageBoxW';для юникода (win32wx.inc, win64wx.inc)

  import  	tmp,\
	  		MyDllProc,	  	'MyDllProc'
;<-----------------------EXE for DLLx64 RUN SRC-----------------------------
[*ENDTXT*]
[*ENDPRO*]
