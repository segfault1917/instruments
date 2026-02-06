LIB Project
SimplestLib
Minimal Statically linked library (*.lib) 
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0
1=4,O,$B\RC.EXE /v,1
2=3,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",2
3=9,O,$B\LIB.EXE,3
4=0,0,,5
5=rsrc.obj,O,$B\CVTRES.EXE,rsrc.res
6=*.obj,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",*.asm
7=0,0,"$E\x32dbg",5
[MakeFiles]
0=SimplestLib.rap
1=SimplestLib.rc
2=SimplestLib.asm
3=SimplestLib.obj
4=SimplestLib.res
5=SimplestLib.exe
6=SimplestLib.def
7=SimplestLib.dll
8=SimplestLib.txt
9=SimplestLib.lib
10=SimplestLib.mak
11=SimplestLib.hla
12=SimplestLib.com
13=SimplestLib.ocx
14=SimplestLib.idl
15=SimplestLib.tlb
16=SimplestLib.sys
[Resource]
[StringTable]
[Accel]
[VerInf]
[Group]
Group=Added files,Assembly,Resources,Misc,Modules
1=2
2=2
3=4
4=4
[*ENDDEF*]
[*BEGINTXT*]
SimplestLib.Asm
.386
.model flat, stdcall
option casemap :none
include windows.inc
include kernel32.inc
include user32.inc
includelib user32.lib
includelib kernel32.lib

include SimplestLib.Inc

MyProcFromLib			PROTO 

.data
szText		db	"Goood!",0
szCaption	db	"MyProcFromLib",0

.code
MyProcFromLib proc

invoke MessageBox,NULL, addr szText, addr szCaption,MB_OK	
	
	ret

MyProcFromLib endp

end
[*ENDTXT*]
[*BEGINTXT*]
SimplestLib.Inc
[*ENDTXT*]
[*BEGINTXT*]
SimplestLib.Def
LIBRARY SimplestLib
EXPORTS MyProcFromLib
[*ENDTXT*]
[*BEGINTXT*]
SimplestLib.Txt
Minimal lib (Statically linked library) application.

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

;SimplestLib.Inc for SimpleLib.lib
;MyProcFromLib			PROTO 
[*ENDTXT*]
[*ENDPRO*]
