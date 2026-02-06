Win64 App
1tmp
Simplest WinApp. LIKE MASM32 INCLUDE WINxxAX.INI (WITH .IF)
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
; example of simplified Windows programming using complex macro features

include 'win64ax.inc' ; you can simply switch between win32ax, win32wx, win64ax and win64wx here

.code
  start:
  	invoke	MessageBox,NULL,"Hi! I'm the example program!",<invoke GetCommandLine>,MB_OK
	;stdcall MyProc,NULL	;x86
	fastcall MyProc,NULL	;x64
	invoke	ExitProcess,0
	
	proc MyProc HWND	
	invoke MessageBox,[HWND],'Inside MyProc',pszMyProc,MB_OK
	mov eax,0
	ret
	endp
.end start
;####################################################
.data
pszMyProc TCHAR "MyProc",0
[*ENDTXT*]
[*BEGINTXT*]
1tmp.Txt
MessageBox Simpest App Like MASM32 (with .if, win32ax, win32wx, win64ax and win64wx) 

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

[*ENDTXT*]
[*ENDPRO*]
