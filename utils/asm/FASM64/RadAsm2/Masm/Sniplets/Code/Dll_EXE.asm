;Этой прогой вызываем ф-ции из DLL по имени (TxtFunc_1) ординалу(TxtFunc_2)
;Отражены явное(Explicit Linkage) и неявное(Implicit Linkage) связывания
.386
.model flat, stdcall
option casemap:none
include \masm32\include\windows.inc
include \masm32\include\kernel32.inc

includelib \masm32\lib\kernel32.lib
; --------------------------------------------------
; this lib was created when Dll_0.dll was assembled
includelib D:\RadASM\Masm\Projects\Dll_0\Dll_0.lib
TxtFunc_1 PROTO :DWORD ; the test function prototype
;Этого достаточно, для неявного связывания (Implicit Linkage)
;Для явного связывания (Explicit Linkage) вызываются функции:
;LoadLibrary,GetProcAddress,FreeLibrary
; --------------------------------------------------
.data?
TxtFunc_2 	dd ?
hLib		dd ?
.data
Lib_Name    db "Dll_0.dll",0
Msg1      	db "By Function Name Text no.1",0
Msg2      	db "By Function Ordinal Text no.2",0
.code
start:
;If this parameter is NULL, GetModuleHandle returns a handle to the file used to create the calling process.
invoke LoadLibrary, addr Lib_Name;Грузим Dll - ку вручную
mov hLib,eax;Получили хэндл dll - ки
invoke GetProcAddress,hLib,00000002h
							;(@2)lpProcName [in] Pointer to a null-terminated string that specifies the function or
 							;variable name, or the function's ordinal value. If this parameter is an ordinal 
 							;value, it must be in the low-order word; the high-order word must be zero.
 							
 							;If the function succeeds, the return value is the address of the exported 
 							;function or variable.
mov TxtFunc_2,eax
push offset Msg2
call TxtFunc_2; то же что и call [TxtFunc_2]- Вызов функции по ординалу

invoke FreeLibrary,hLib;Выгружаем библиотеку 
     
invoke TxtFunc_1,addr Msg1

invoke ExitProcess,NULL
end start
;Данные .def файла dll-ки. Это просто для информации и на это можно не обращать внимания:#####################
;Info:
;EXPORTS                   ;entryname[=internalname] [@ordinal [NONAME]] [PRIVATE] [DATA]
;    TxtFunc_1    
;    TxtFunc_2    @2 NONAME;PRIVATE;Имя ф-ции не будет включено в таблицу экспорта,будет включен ординал-2
;TxtFunc_1 PROTO :DWORD
;TxtFunc_2 PROTO :DWORD
;TxtFunc_2 proc lpzString:DWORD
;############################################################################################################# 