Win32 App
MsgeBox
Smallest Win32 Program. A special linker,  linker keys, stub file are used (RadAsm: Project->Project Options->Link).
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0
1=4,O,$B\RC.EXE /v,1
2=3,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",2
3=5,O,$B\LINK2.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
4=0,0,,5
5=rsrc.obj,O,$B\CVTRES.EXE,rsrc.res
6=*.obj,O,$B\ML.EXE /c /coff /Cp /nologo /I"$I",*.asm
7=0,0,"$E\x32dbg",5
11=4,O,$B\RC.EXE /v,1
12=3,O,$B\ML.EXE /c /coff /Cp /Zi /Zd /nologo /I"$I",2
13=5,O,$B\LINK.EXE /SUBSYSTEM:WINDOWS /DEBUG /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
14=0,0,,5
15=rsrc.obj,O,$B\CVTRES.EXE,rsrc.res
16=*.obj,O,$B\ML.EXE /c /coff /Cp /Zi /Zd /nologo /I"$I",*.asm
17=0,0,"$E\x32dbg",5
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

include windows.inc
include kernel32.inc
include user32.inc
includelib user32.lib
includelib kernel32.lib

;.data убираем секцию из *.exe

.code
start:

jmp @F
MsgCaption      db "Smallest Prog",0
MsgBoxText      db "Win32 Assembly is Great!",0
@@:
	invoke MessageBox, NULL,addr MsgBoxText, addr MsgCaption, MB_OK
	invoke ExitProcess,NULL
	
end start
[*ENDTXT*]
[*BEGINTXT*]
MsgeBox.Inc
;include windows.inc
;include kernel32.inc
;include user32.inc
;includelib user32.lib
;includelib kernel32.lib
;
;.data
;MsgCaption      db "Smalest Prog",0
;MsgBoxText      db "Win32 Assembly is Great!",0
[*ENDTXT*]
[*BEGINTXT*]
MsgeBox.Txt
Smallest Prog.

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

Уменьшение разимеров файла используется за счёт размещение данных в секции кода
и использования возможностей линкера (каждый линкер индивидуален) и его ключей.
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
+Линкеры для ументшения кода и экспериментов                          +
+Папка с masm32\BIN\LINKERS\                                          +
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

LINK.EXE		- Оригинальный линкер masm32 8 (462 899 байт) Имеет секцию кода .reloc - удаляется ключём /FIXED либо
				  ключём /MERGE:.reloc=.text убрать также можно
LINK1.EXE		- Альтернативный линкер (852 296 байт) Имеет секцию кода .reloc - удаляется ключём /FIXED
				  ключём /MERGE:.reloc=.text убрать нельзя
LINK2.EXE		- Альтернативный линкер (462 899 байт) не имеет секции кода .reloc, удаляет инфу о компьютере, где проводилась линковка 
				  но лучше использовать всё-таки ключ /FIXED либо ключ /MERGE:.reloc=.text
64stub.exe		- Заглушка, которая копируется в начало exe файла, убирая надпись:"This program cannot be run in DOS mode" 
				  и другую служебную инфу, таким образом сокращая файл. Используется совместно с ключём /STUB:64stub.exe				  
Ключи линкера:
/FIXED
/STUB:64stub.exe
/MERGE:.reloc=.text (MERGE:.rdata=.text и т.п.)
/ALIGN:16               

Для RadAsm: Project->Project Options->Link
Линкеры и 64stub.exe должны находиться в папке masm32\BIN\LINKERS\
/ALIGN:16  выравнивания секций в исполняемом файле по границе в 16 байт. Это означает, что каждая секция будет выровнена по адресу, кратному 16.
Можно обрезать конец файла WinHex-ом - размер будет ещё меньше.
/FILEALIGN:512 для больших файлов можно использовать, на маленькие не влияет.
Дополнительная инфа о секциях - смотри в фале masm32\BIN\LINKERS\Лекция.pdf

Пример строки линкера и кода. Наименьший размер ():
;------------------------Строка линкера для RadAsm------------------------------------------
LINK2.EXE:
5,O,$B\LINK2.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
LINK2.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:
размер: 592 байта

LINK1.EXE:
5,O,$B\LINK1.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
LINK2.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:
размер: 672 байта

LINK.EXE:
5,O,$B\LINK.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:"$L" /OUT:"$5",3
LINK2.EXE /FIXED /STUB:64stub.exe /MERGE:.rdata=.text /SUBSYSTEM:WINDOWS /ALIGN:16 /RELEASE /VERSION:4.0 /LIBPATH:
размер: 672 байта


[*ENDTXT*]
[*ENDPRO*]
