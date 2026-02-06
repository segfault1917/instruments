Dll Project
libreria
Basic template for a DLL
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0
1=4,O,$B\RC.EXE /v,1
2=3,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",2
3=7,O,$B\LINK.EXE /SUBSYSTEM:WINDOWS /RELEASE /DLL /DEF:$6 /LIBPATH:"$L" /OUT:"$7",3
4=0,0,,5
5=rsrc.obj,O,$B\CVTRES.EXE,rsrc.res
6=*.obj,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",*.asm
7=0,0,$E\x32dbg,5
[MakeFiles]
0=libreria.rap
1=libreria.rc
2=libreria.asm
3=libreria.obj
4=libreria.res
5=libreria.exe
6=libreria.def
7=libreria.dll
8=libreria.txt
9=libreria.lib
10=libreria.mak
11=libreria.hla
12=libreria.com
13=libreria.ocx
14=libreria.idl
15=libreria.tlb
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
libreria.Asm
.386 
.model flat,stdcall 
option casemap:none 

include libreria.inc


.code
Starting_point proc hInstance:HINSTANCE, reason:DWORD, reserved1:DWORD

	.if reason==DLL_PROCESS_ATTACH
		;Initialization
	.elseif reason==DLL_PROCESS_DETACH
		;Memory cleaning
	.elseif reason==DLL_THREAD_ATTACH
		
	.elseif  reason== DLL_THREAD_DETACH
		
	.endif

	mov  eax,TRUE
	ret
Starting_point Endp

;Functions:

End Starting_point
[*ENDTXT*]
[*BEGINTXT*]
libreria.Inc
include windows.inc 
include user32.inc 
include kernel32.inc 
includelib user32.lib 
includelib kernel32.lib

.data 
[*ENDTXT*]
[*BEGINTXT*]
libreria.Def
LIBRARY   libreria
EXPORTS    
[*ENDTXT*]
[*ENDPRO*]
