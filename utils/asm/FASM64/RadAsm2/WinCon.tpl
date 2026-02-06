Console App
WinConMasm32
Simplest Windows Console Application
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
 ; ######################################################
start:
 Main proc
   LOCAL InputBuffer[128] :BYTE  ;буффер для ввода
   LOCAL hOutPut          :DWORD ;хэндл для вывода
   LOCAL hInput           :DWORD ;хэндл для ввода
   LOCAL lpszBuffer       :DWORD ;адрес буфера
   LOCAL nRead            :DWORD ;прочитано байт
   LOCAL nWriten          :DWORD ;напечатано байт

   ;устанавливаем титл окна
   invoke SetConsoleTitle, addr ConsoleTitle

   ;получаем хэндл для вывода
   invoke GetStdHandle, STD_OUTPUT_HANDLE
   mov hOutPut, eax

   ;печатаем "Type something > "
   invoke WriteConsole, hOutPut, addr MsgToType, 17, addr nWriten,NULL

   ;получаем хэндл для ввода
   invoke GetStdHandle,STD_INPUT_HANDLE
   mov hInput, eax

   ;вводим
   invoke ReadConsole, hInput, addr InputBuffer, 10, ADDR nRead, NULL

   ;печатаем "You typed > "
   invoke WriteConsole, hOutPut, addr MsgTyped, 12, addr nWriten, NULL

   ;печатаем то, что ввели
   invoke WriteConsole, hOutPut, addr InputBuffer, nRead, addr nWriten, NULL

   ;задержка, чтобы полюбоваться
   invoke Sleep, 2000d

   ;выход
   invoke ExitProcess,0
 Main endp

 ; ######################################################

end start
[*ENDTXT*]
[*BEGINTXT*]
WinConMasm32.Inc
include windows.inc
include kernel32.inc 
include user32.inc 
includelib kernel32.lib 
includelib user32.lib 

.data

MsgToType         db "Type something > "
MsgTyped         db "You typed > "
ConsoleTitle db 'Input & Output',0
[*ENDTXT*]
[*BEGINTXT*]
WinConMasm32.Txt
Простейшее консольное приложение Windows (не DOS) c использованием функций библиотеки masm32 (masm32.inc, masm32.lib) 
[*ENDTXT*]
[*ENDPRO*]
