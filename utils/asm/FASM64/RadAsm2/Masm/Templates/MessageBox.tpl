Win32 App
MsgeBox
MessageBox - Minimal application without resources
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0
1=4,O,$B\RC.EXE /v,1
2=3,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",2
3=5,O,$B\LINK.EXE /SUBSYSTEM:WINDOWS /RELEASE /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
4=0,0,,5
5=rsrc.obj,O,$B\CVTRES.EXE,rsrc.res
6=*.obj,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",*.asm
7=0,0,"$E\x32dbg",5
[MakeFiles]
0=MsgeBox.rap
1=MsgeBox.rc
2=MsgeBox.asm
3=MsgeBox.obj
4=MsgeBox.res
5=MsgeBox.exe
6=MsgeBox.def
7=MsgeBox.dll
8=MsgeBox.txt
9=MsgeBox.lib
10=MsgeBox.mak
11=MsgeBox.hla
12=MsgeBox.com
13=MsgeBox.ocx
14=MsgeBox.idl
15=MsgeBox.tlb
16=MsgeBox.sys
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
MsgeBox.Asm
.386
.model flat, stdcall
option casemap:none

include MsgeBox.Inc

.code
start:
	invoke MessageBox, NULL,addr MsgBoxText, addr MsgCaption, MB_OK
	invoke ExitProcess,NULL
end start
[*ENDTXT*]
[*BEGINTXT*]
MsgeBox.Inc
include windows.inc
include kernel32.inc
include user32.inc
includelib user32.lib
includelib kernel32.lib

.data
MsgCaption      db "Smalest Prog",0
MsgBoxText      db "Win32 Assembly is Great!",0
[*ENDTXT*]
[*BEGINTXT*]
MsgeBox.Txt
MessageBox - Minimal application without resources.

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

[*ENDTXT*]
[*ENDPRO*]
