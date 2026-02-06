Win32 App
t1
MsgBoxApp32ax - Minimal application without resources. INCLUDE WIN32AX.INI (with .if)
[*BEGINPRO*]
[*BEGINDEF*]
[MakeDef]
Menu=0,1,0,0,1,1,1,1,0,0,0,0,0,0,0,0
1=4,O,$B\GORC /r,1
2=5,O,$A\FASM,2,5
3=0,
4=0,0,,5
5=
6=
7=0,0,"$E\x32\x32dbg",5
11=
12=5,O,$A\FASM,2,5
13=0,
14=0,0,,5
15=
16=
17=0,0,"$E\x32\x32dbg",5
[MakeFiles]
0=t1.rap
1=t1.rc
2=t1.asm
3=t1.obj
4=t1.res
5=t1.exe
6=t1.def
7=t1.dll
8=t1.txt
9=t1.lib
10=t1.mak
[Resource]
[StringTable]
[Accel]
[VerInf]
[Group]
Group=Assembly,Resources,Misc,Modules,Text
1=1
2=1
3=1
4=
5=
[*ENDDEF*]
[*BEGINTXT*]
t1.Asm
format PE GUI 4.0;format PE GUI 4.0 at 13150000h

entry MyEntry

include 'win32ax.inc'

include 't1.inc'

section '.code' code readable executable

MyEntry:
	invoke MessageBox,NULL,Caption,Text,MB_OK
	invoke MessageBox,NULL,"C win32ax.inc можно и так!",Text,MB_OK
ExitApp:
	invoke ExitProcess,0

;include '2.inc';Можно инклуд не в начале, а здесь :)

section '.idata' import data readable writeable

  library 	kernel, 'KERNEL32.DLL',\
	  		user,   'USER32.DLL'
			
  ;Import   Func Names (full):				
  import  	kernel,\
	  		ExitProcess,	'ExitProcess'

  import  	user,\
	  		MessageBox,	  	'MessageBoxA'
[*ENDTXT*]
[*BEGINTXT*]
t1.Inc
section '.data' data readable writeable

Caption db 'Моя первая программа.',0
Text 	db 'Всем привет!',0


[*ENDTXT*]
[*BEGINTXT*]
t1.Txt
MsgBoxApp32ax - Minimal application without resources. INCLUDE WIN32AX.INI (with .if).

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

;Вопрос:
;Что сделать, чтобы неициализированные данные не увеличивали размер *.exe файла?
;Ответ:
;Cекция неинициализированных данных, обязательно после .data
;название секции не важно (.data?, .udata, .bss).
;Можно не создавать секции, неинициализированных данных, а 
;поместить в конце .data - размер файла не увеличиться.
;Увеличиться, если последним поставить строку инициализированных данных
;section '.data?' readable writeable
;section '.udata' readable writeable 
;section '.bss' readable writeable;секция неинициализированных данных, обязательно после .data
  hinstance dd ?
  hwnd dd ?
  wc WNDCLASS
  msg MSG
  x3 dd 2000 dup(?); то же x3 rd 2000
  ;h dd 1 ;если раскомментировать размер файла вырастет!!!, несмотря на имя секции
[*ENDTXT*]
[*ENDPRO*]
