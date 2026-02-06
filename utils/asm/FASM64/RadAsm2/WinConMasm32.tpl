Console App
WinConMasm32
Simplest Windows (NOT DOS) Console Application with masm32 StdOut, StdIn
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0
1=4,O,$B\RC.EXE /v,1
2=3,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",2
3=5,O,$B\LINK.EXE /SUBSYSTEM:CONSOLE /RELEASE /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
4=0,0,,5
5=rsrc.obj,O,$B\CVTRES.EXE,rsrc.res
6=*.obj,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",*.asm
7=0,0,"$E\x32\x32dbg",5
[MakeFiles]
0=WinConMasm32.rap
1=WinConMasm32.rc
2=WinConMasm32.asm
3=WinConMasm32.obj
4=WinConMasm32.res
5=WinConMasm32.exe
6=WinConMasm32.def
7=WinConMasm32.dll
8=WinConMasm32.txt
9=WinConMasm32.lib
10=WinConMasm32.mak
11=WinConMasm32.hla
12=WinConMasm32.com
13=WinConMasm32.ocx
14=WinConMasm32.idl
15=WinConMasm32.tlb
16=WinConMasm32.sys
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
WinConMasm32.Asm
.386
.model flat, stdcall  ;32 bit memory model
option casemap :none  ;case sensitive
	
include WinConMasm32.Inc

.code	
start:	
xor eax,eax

invoke StdOut, addr Msg ; Output Proc

invoke StdIn, addr buf,LengthOf buf ;Input Proc

invoke ExitProcess, 0

end start
[*ENDTXT*]
[*BEGINTXT*]
WinConMasm32.Inc
include kernel32.inc
include masm32.inc
includelib kernel32.lib
includelib masm32.lib
	
.data	
Msg db "Press Enter to Exit",0ah,0dh,0

.data?	
buf db 100 dup (?)
.stack 4096;stack segment – 4096 bytes
[*ENDTXT*]
[*BEGINTXT*]
WinConMasm32.Txt
[*ENDTXT*]
[*ENDPRO*]
