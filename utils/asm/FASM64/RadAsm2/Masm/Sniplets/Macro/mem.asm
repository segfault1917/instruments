.486                      ; create 32 bit code
.model flat, stdcall      ; 32 bit memory model
option casemap :none      ; case sensitive

;подключаем макросы и библиотеки
include \masm32\include\windows.inc
include \masm32\macros\macros.asm
include \masm32\macros\windows.asm
uselib kernel32, user32, masm32

;структурка, в которую мы запишем свой jump
;на код нашего перехватчика функции
JUMPNEAR STRUCT
opcd BYTE ?
reladdr DWORD ?
JUMPNEAR ENDS

global_hook_cnt = 0

;Макрос для вызова оригинальной функции
;с оригинальными параметрами из тела перехватчика
;(пример - далее)
;func - имя перехваченной функции
;args - число аргументов
;have_prologue - имеет ли функция пролог
;(то есть, есть ли в ее начале команды mov edi,edi, push ebp; mov ebp, esp)
;(не задавайте для функций с числом аргументов больше 0, они всегда имеют пролог)

HOOK_ORIGINAL_CALL MACRO func:REQ, args:=< 0 >, have_prologue:=< 1 >
	cnt = 0
	REPEAT args
	  push [ebp+(&args - cnt + 1)*4]
	  cnt = cnt + 1
	ENDM

	push offset @CatStr(next_inst_, %global_hook_cnt)

	IF have_prologue EQ 1
	  push ebp
	  mov ebp,esp
	ENDIF

	mov eax,@CatStr(&func, _hook)
	add eax,5
	jmp eax
	@CatStr(next_inst_, %global_hook_cnt):

	global_hook_cnt = global_hook_cnt + 1
ENDM


;Макрос для вызова оригинальной функции
;с произвольными параметрами из любого места программы
;(если перехват установлен)
;(пример - далее)
;func - имя перехваченной функции
;have_prologue - имеет ли функция пролог
;(не задавайте для функций с числом аргументов больше 0, они всегда имеют пролог)
;params - список аргументов функции

HOOK_ORIGINAL_CALL_PARAM MACRO func:REQ, have_prologue:=< 1 >, params:VARARG
	count = 0
	FOR xparam, <params>
	  count = count + 1
	  @CatStr(var,%count) TEXTEQU @CatStr(&xparam)
	ENDM

	REPEAT count
	  push @CatStr(var,%count)
	  count = count - 1
	ENDM

	push offset @CatStr(next_inst_, %global_hook_cnt)

	IF have_prologue EQ 1
	  push ebp
	  mov ebp,esp
	ENDIF

	mov eax,@CatStr(&func, _hook)
	add eax,5
	jmp eax
	@CatStr(next_inst_, %global_hook_cnt):

	global_hook_cnt = global_hook_cnt + 1
ENDM

;Макрос для установки перехвата
;(пример - далее)
;lib - имя библиотеки, в которой содержится функция
;func - имя функции
;hook_label - название метки, по которой лежит наше тело перехватчика
;ifload - загрузить ли предварительно библиотеку (0 по умолчанию)
;have_prologue - имеет ли функция пролог
;(не задавайте для функций с числом аргументов больше 0, они всегда имеют пролог)


SET_HOOK MACRO lib:REQ, func:REQ, hook_label:REQ, ifload:=< 0 >, have_prologue:=< 1 >
	%ECHO [The hook on &func is SET on @CatStr(%@Line) Line]

	.data?
	@CatStr(libn, %global_hook_cnt) dd ?

	IFNDEF &func&_hook_
	  @CatStr(&func, _hook) dd ?
	  @CatStr(&func, _hook_) EQU <1>
	ENDIF

	IF have_prologue EQ 0
	  IFNDEF &func&_prologue_
	    @CatStr(&func, _prologue1) dw ?
	    @CatStr(&func, _prologue2) db ?
	    @CatStr(&func, _prologue3) dw ?
	    @CatStr(&func, _prologue_) EQU <1>
	  ENDIF
	ENDIF

	@CatStr(protect_, %global_hook_cnt) dd ?

	.code
	IF ifload EQ 1
	  mov @CatStr(libn, %global_hook_cnt), FUNC(LoadLibrary,chr$("&lib"))
	ELSE
	  mov @CatStr(libn, %global_hook_cnt), FUNC(GetModuleHandle,chr$("&lib"))
	ENDIF

	mov @CatStr(&func, _hook), FUNC(GetProcAddress, @CatStr(libn, %global_hook_cnt), chr$("&func"))

	invoke VirtualProtect, @CatStr(&func, _hook), sizeof JUMPNEAR, PAGE_READWRITE,  offset @CatStr(protect_, %global_hook_cnt)

	mov eax, @CatStr(&func, _hook)

	IF have_prologue EQ 0
	  mov cx, word ptr [eax]
	  mov @CatStr(&func, _prologue1), cx
	  mov cl, byte ptr [eax+2]
	  mov @CatStr(&func, _prologue2), cl
	  mov cx, word ptr [eax+3]
	  mov @CatStr(&func, _prologue3), cx
	ENDIF

	assume eax: ptr JUMPNEAR
	mov [eax].opcd, 0e9h
	mov ecx, offset &hook_label
	sub ecx,@CatStr(&func, _hook)
	sub ecx,5
	mov [eax].reladdr,ecx
	assume eax:nothing

	invoke VirtualProtect, @CatStr(&func, _hook), sizeof JUMPNEAR, @CatStr(protect_, %global_hook_cnt), offset @CatStr(protect_, %global_hook_cnt)

	global_hook_cnt = global_hook_cnt + 1
ENDM

;Макрос для снятия перехвата
;(пример - далее)
;func - имя функции
;have_prologue - имеет ли функция пролог
;(не задавайте для функций с числом аргументов больше 0, они всегда имеют пролог)

REMOVE_HOOK MACRO func:REQ, have_prologue:=< 1 >
	%ECHO [The hook on &func is REMOVED on @CatStr(%@Line) Line]

	.data?
	@CatStr(protect_, %global_hook_cnt) dd ?

	.code
	invoke VirtualProtect, @CatStr(&func, _hook), sizeof JUMPNEAR, PAGE_READWRITE,  offset @CatStr(protect_, %global_hook_cnt)

	mov eax, @CatStr(&func, _hook)

	IF have_prologue EQ 0
	  mov cx, @CatStr(&func, _prologue1)
	  mov word ptr [eax], cx
	  mov cl, @CatStr(&func, _prologue2)
	  mov byte ptr [eax+2], cl
	  mov cx, @CatStr(&func, _prologue3)
	  mov word ptr [eax+3], cx
	ELSE
	  mov word ptr [eax], 0ff8bh
	  mov byte ptr [eax+2], 55h
	  mov word ptr [eax+3], 0e589h
	ENDIF

	invoke VirtualProtect, @CatStr(&func, _hook), sizeof JUMPNEAR, @CatStr(protect_, %global_hook_cnt), offset @CatStr(protect_, %global_hook_cnt)

	global_hook_cnt = global_hook_cnt + 1
ENDM




;начало примера
.code

;Тело нашего перехватчика для функции MessageBoxA
MyFunc:
	push ebp
	mov ebp,esp
	;сюда можно поместить любой код
	;[ebp+8] будет содержать первый аргумент функции
	;[ebp+12] - второй аргумент и т.д.
	;[ebp+4] будет содержать адрес возврата из функции


	;вызываем оригинальную функцию с переданными параметрами
	HOOK_ORIGINAL_CALL MessageBoxA, 4
	;это эквивалентно записи
	;HOOK_ORIGINAL_CALL_PARAM MessageBoxA,1,  [ebp+8], [ebp+12], [ebp+16], [ebp+20]

	;а теперь подменим параметры (текст месадж бокса и иконку):
	HOOK_ORIGINAL_CALL_PARAM MessageBoxA,1,  [ebp+8], chr$("ахаха, перехват быдлозащиты!"), [ebp+16], MB_SYSTEMMODAL or MB_ICONERROR


	;сюда тоже можно поместить любой код
	;[ebp+8] будет содержать первый аргумент функции
	;[ebp+12] - второй аргумент и т.д.
	;[ebp+4] будет содержать адрес возврата из функции
	;регистр eax будет содержать возвращенное функцией значение
	;его можно заменить здесь

	pop ebp
	retn 4*4; (число аргументов функции MessageBoxA) * 4



;Тело перехватчика GetTickCount (помните, не факт, что это заработает на вашей системе, как я уже говорил!)
MyFunc2:
	push ebp
	mov ebp,esp
	;сюда можно поместить любой код
	;[ebp+4] будет содержать адрес возврата из функции


	;вызываем оригинальную функцию
	HOOK_ORIGINAL_CALL GetTickCount, 0, 0
	;это эквивалентно записи
	;HOOK_ORIGINAL_CALL_PARAM GetTickCount,0


	;сюда тоже можно поместить любой код
	;[ebp+4] будет содержать адрес возврата из функции
	;регистр eax будет содержать возвращенное функцией значение, его можно заменить здесь

        mov eax,1337 ;вот мы и подменили ответ функции

	pop ebp
	ret ;(0 аргументов у GetTickCount, поэтому просто ret)


;Точка входа в DLL

LibMain proc instance:DWORD,reason:DWORD,reserved:DWORD
  LOCAL buf [20] :byte ;локальная переменная для хранения значения, возвращенного GetTickCount

  .if reason == DLL_PROCESS_ATTACH ;если наша DLL свежезагружена
    ;устанавливаем перехват MessageBoxA
    SET_HOOK user32.dll, MessageBoxA, MyFunc

    ;этот вызов будет перехвачен
    invoke MessageBox,0,chr$("Hooked message box"),chr$("Test"),MB_SYSTEMMODAL or MB_ICONINFORMATION

    ;этот вызов не будет перехвачен - он выполняется в обход тела перехватчика
    HOOK_ORIGINAL_CALL_PARAM MessageBoxA,1,  0,chr$("Message box call without hook"),chr$("Test"),MB_SYSTEMMODAL or MB_ICONINFORMATION

    ;снимаем перехват
    REMOVE_HOOK MessageBoxA

    ;этот вызов уже не перехватывается
    invoke MessageBox,0,chr$("Original message box call"),chr$("Test"),MB_SYSTEMMODAL or MB_ICONINFORMATION

    ;теперь установим перехват GetTickCount (эта функция не имеет пролога)
    SET_HOOK kernel32.dll, GetTickCount, MyFunc2, 0, 0

    ;этот вызов перехвачен, и значение тут подменено - 1337
    invoke GetTickCount

    ;преобразуем ответ функции в текстовый вид
    invoke wsprintf,addr buf,chr$("%u"),eax

    ;выведем ответ, который вернула GetTickCount (он тут подменен)
    invoke MessageBox,0,addr buf,chr$("Test"),MB_SYSTEMMODAL or MB_ICONINFORMATION

    ;убираем перехват
    REMOVE_HOOK GetTickCount, 0

    ;этот вызов уже не перехвачен
    invoke GetTickCount

    ;преобразуем ответ функции в текстовый вид
    invoke wsprintf,addr buf,chr$("%u"),eax

    ;выведем ответ, который вернула GetTickCount
    invoke MessageBox,0,addr buf,chr$("Test"),MB_SYSTEMMODAL or MB_ICONINFORMATION

    mov eax,1 ;сообщаем об успешной загрузке нашей DLL

  .endif
ret
LibMain ENDP

end LibMain