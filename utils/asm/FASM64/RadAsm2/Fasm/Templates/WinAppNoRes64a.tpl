Win64 App
1tmp
Message Loop and  WindowProc as main func. INCLUDE WIN64A.INI (without .if)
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
format PE64 GUI 5.0;format PE64 GUI 4.0 at 13150000h
entry Start

include 'win64a.inc'; Win64 programming headers (ASCII)
include '1tmp.inc'

section '.text' code readable executable

Start:
  sub rsp, 8		; Make stack dqword aligned

  invoke GetModuleHandle, 0
  mov [wc.hInstance], rax
  invoke LoadIcon, 0, IDI_APPLICATION
  mov [wc.hIcon], rax
  mov [wc.hIconSm], rax
  invoke LoadCursor, 0, IDC_ARROW
  mov [wc.hCursor], rax
  invoke RegisterClassEx, wc
  test rax, rax
  jz error

  invoke CreateWindowEx, 0, _class, _title, WS_VISIBLE + WS_DLGFRAME + WS_SYSMENU,\
                         128, 128, 256, 192, NULL, NULL, [wc.hInstance], NULL
  test rax, rax
  jz error

msg_loop:
  invoke GetMessage, msg, NULL, 0, 0
  cmp eax, 1
  jb end_loop
  jne msg_loop
  invoke TranslateMessage, msg
  invoke DispatchMessage, msg
  jmp msg_loop

error:
  invoke MessageBox, NULL, _error, NULL, MB_ICONERROR + MB_OK

end_loop:
  invoke ExitProcess, [msg.wParam]

proc WindowProc uses rbx rsi rdi, hwnd,wmsg,wparam,lparam

; Note that first four parameters are passed in registers,
; while names given in the declaration of procedure refer to the stack
; space reserved for them - you may store them there to be later accessible
; if the contents of registers gets destroyed. This may look like:
;       mov     [hwnd],rcx
;       mov     [wmsg],edx
;       mov     [wparam],r8
;       mov     [lparam],r9

  cmp edx, WM_DESTROY
  je .wmdestroy

.defwndproc:
  invoke DefWindowProc, rcx, rdx, r8, r9
  jmp .finish
  
.wmdestroy:
  invoke PostQuitMessage, 0
  xor eax, eax
  
.finish:
  ret
endp
;####################################################
;include '3.inc';Можно инклуд не в начале, а здесь :)
;####################################################
section '.idata' import data readable writeable

  library kernel32, 'KERNEL32.DLL',\
	  user32, 'USER32.DLL'

  include 'api\kernel32.inc'
  include 'api\user32.inc'
[*ENDTXT*]
[*BEGINTXT*]
1tmp.Inc
section '.data' data readable writeable

  ;TCHAR - для удобства перехода между ASCII и юникодом (win64a.inc и win64w.inc)
  ;_title db 'Win64 program template', 0;Тоже пойдет - ; Win64 programming headers (ASCII)
  _title TCHAR 'Win64 program template', 0
  _class TCHAR 'FASMWIN64', 0
  _error TCHAR 'Startup failed.', 0

  wc WNDCLASSEX sizeof.WNDCLASSEX, 0, WindowProc, 0, 0, NULL, NULL, NULL, COLOR_BTNFACE + 1, NULL, _class, NULL

  msg MSG
[*ENDTXT*]
[*BEGINTXT*]
1tmp.Txt
Message Loop and  WindowProc as main func. INCLUDE WIN64A.INI (without .if)

++++++++++++++++++++++First Steps Zone+++++++++++++++++++++++++++++++++
+Код сгенерирован с помощью шаблона (Template) к RadAsm 2.2.0.0       +
+Youtube: youtube.com/@firststepsforward. Сайт: assembler-code.com.   +
+Дополнительную информацию, программы, исходники можно найти на сайте.+
+++++++++++++++++++++assembler-code.com++++++++++++++++++++++++++++++++

;64-битовое программирование в Windows на ассемблере (Пирогов Владислав Юрьевич)
;
;	Для того, чтобы начать писать 64-битовые программы достаточно 
;	1. Узнать структуру программы; 
;	2. Использовать правильное соглашение вызова системных и вообще функций.
;    Программирование в Windows.
;    В 64-битовых Windows принята следующая конвенция вызова функций (в том числе вызов функций API).
;    1. Первые четыре параметра передаются в функцию через регистры: rcx, rdx, r8, r9. Остальные параметры (если они есть) передаются через стек.
;    2. Перед вызовом функции резервируется область в стеке, на случай, если вызываемая функция "захочет" временно сохранить параметры в стеке.
;		Таким образом, параметры, которые передаются через стек, помещаются туда после резервируемой области.
;    3. При передаче параметров, размер которых меньше 64 бит, передаются как 64-битовые параметры.
;		При этом следует обнулить старшие биты. Параметры, большие 64-бит передаются по ссылке.
;    4. Данные возвращаются через регистр rax. Если возвращаемое значение имеет размер больший 64 бит, 
;		то данное передается через область памяти, адрес которой передается в первом параметре. Для возвращения может также использоваться регистр xmm0.
;    5. Все регистры при вызове функций сохраняются за исключением rax, rcx, rdx, r8, r9, r10, r11, сохранность которых не гарантируется.
;    6. Граница стека должна быть выровнена по адресу кратному 16.
;    Рассмотрим в общих чертах схему вызова функции API с пятью параметрами.
    ...
    sub rsp,40 ; резервируем стек
    mov qword ptr [rsp+32],par5
    mov r9,par4
    mov r8,par3,
    mov rdx,par2
    mov rcx,par1
    call f_api64
    ...
    add rsp,40 ;восстанавливаем стек
    ...

;    Обратите внимание, что в нашем случае стек с учетом адреса возврата при вызове функции оказывается выровненным на величину кратную 16 (48 байт). 
;	С учетом такого выравнивания вызов функции, содержащей только 4 параметра будет выглядеть так

    sub rsp,40 ; резервируем стек
    mov r9,par4
    mov r8,par3,
    mov rdx,par2
    mov rcx,par1
    call f_api64
    ...
    add rsp,40 ;восстанавливаем стек
    
;===========================================================================================================================================================
;В 64-битном режиме же принято одно соглашение о вызове и заключается оно в следующем (WASM.RU):
;
;    Первые 4 параметра передаются через регистры, если это — указатели или целые числа то передаются они в следующем порядке:
;    1-rcx, 2-rdx, 3-r8, 4-r9. Если это — числа с плавающей точкой, то они передаются через регистры xmm0-xmm3 (о них я расскажу в последующих статьях).
;    При этом в стеке вызывающая функция выделяет место для хранения этих параметров.
;    Следующие параметры передаются через стек.
;    После выполнения процедуры стек очищает от переметров вызывающая функция.
;    Возвращаемое значение функция записывает в rax.
;    После вызова функции должны остаться неизменными регистры: r12-r15, rdi, rsi, rbx, rbp, остальные регистры общего назначения могут после вызова измениться.

;Приведу пример вызова функции SomeFunc с 6 параметрами:

...
sub rsp,6*8;выделяем место в стеке для 6-и параметров

mov rcx,Val1;первый параметр
mov rdx,Val2;второй параметр
mov r8,Val3;третий параметр
mov r9,Val4;четвёртый параметр
mov [rsp+4*8],Val5;пятый - уже через стек
mov [rsp+5*8],Val6;шестой - тоже
call SomeFunc;вызываем функцию
;в регистре rax - возвращённое значение

add rsp,6*8;освобождаем стек от параметров
...

;В ринципе так мы больше писать не будем, потому что существуют макросы fastcall и invoke, отличаются они тем, что если в fastcall стоит инструкция
call Func, то в invoke стоит call [Func]. Только что приведённый код можно переписать в следующем виде:

...
fastcall SomeFunc,Val1,Val2,Val3,Val4,Val5,Val6
...

;Для того, чтобы внутри процедуры обращаться к параметрам по именам нужно перечислить их в макросе proc после имени процедуры, например:

...
proc SomeProc,Param1,Param2,Param3,Param4,Param5,Param6
...

;К параметрам можно обращаться также, как к локальным переменным – по именам.ВАЖНО: В НАЧАЛЕ ИСПОЛНЕНИЯ ПРОЦЕДУРЫ В ПЕРВЫХ 4-Х ПАРАМЕТРАХ ЛЕЖИТ МУСОР,
;ОБРАЩАТЬСЯ К НИМ СЛЕДУЕТ ЧЕРЕЗ РЕГИСТРЫ! 

;---------------------------------------------------------
;Если вы взгланите на код процедуры start (см. Рис.1), то увидите, что для вызова процедур постоянно выделяется и освобождается память в стеке
;(выделено красным), чтобы это оптимизировать нужно вызывать макросы frame и endf в начале и в конце процедуры соответственно, при их использовани
;память выделяется в начале процедуры и освобождается в конце, пример:

proc start
	locals
	Arr1 db 3,2,1,6,7
	Arr2 db 9,8,7,6,5,4,3,2,1,0
	endl
	frame

	int3
	lea rcx,[Arr1]
	fastcall Reverse,rcx,5;вызываем функцию для первого массива

	lea rcx,[Arr2]
	fastcall Reverse,rcx,10;вызываем функцию для второго массива

	endf
	ret
endp

;Из всего выше описанного очевидно, что использование регистра rbp не обязательно, и это можно исправить, достаточно в программе вставить следующие строки:

  prologue@proc equ static_rsp_prologue
  epilogue@proc equ static_rsp_epilogue
  close@proc equ static_rsp_close

;Они заставят использовать вместо rbp только rsp, и rbp тогда можно использовать в своих целях. ОБРАТИТЕ ВНИМАНИЕ:

    ИСПОЛЬЗОВАТЬ ТЛЬКО RSP БУДУТ ПРОЦЕДУРЫ СТОЯЩИЕ ПОСЛЕ ЭТИХ СТРОК
    В ЭТОМ РЕЖИМЕ НЕ НУЖНО ИСПОЛЬЗОВАТЬ frame и endf

;Чтобы Вернуть обратно rbp нужно вставить строки:

  prologue@proc equ prologuedef
  epilogue@proc equ epiloguedef
  close@proc equ
;------------------------------------------------------------------  
;  После просмотра программы сразу возникает вопрос: почему не использован макрос invoke, а вместо этого вызов API-функций происходит вручную? 
;  Потому что использование макроса invoke порождает много лишних команд sub rsp, п/ add rsp, п, между тем как можно сделать это только один раз 
;  (или несколько раз, как в нашем примере). Это вовсе не означает, что такой способ «более правиль­ ный» - наша задача лишь показать альтернативный 
;  способ вызова API-функций. В коде программы нет абсолютно ничего нового, кроме вызова fastcall-функций. 
;  В самом начале командой sub rsp, 8*5 резервируется место в стеке для четырёх параметров и происходит выравнивание стека 
;  на границу 16 байт (32 байта для параметров + 8 байт для выравнивания = 40 байт). Перед использованием функ­ ции 
;  CreateWindowEx в стеке резервируется дополнительно 64 байта под восемь параметров для этой 
;  функции (функция принимает двенадцать параметров; ме­ сто под четыре параметра уже зарезервировано).
[*ENDTXT*]
[*ENDPRO*]
