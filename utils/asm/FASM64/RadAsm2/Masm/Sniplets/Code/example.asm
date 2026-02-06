.486
.model flat, stdcall
option casemap :none

include \masm32\include\windows.inc
include \masm32\macros\macros.asm
include \masm32\macros\no_import.asm


.code
start PROC
	LOCAL buf[128]:BYTE
	LOCAL sz:DWORD
	mov sz, 127
	;подготовка возможности вызовов без таблицы импорта
	noimport_call_prepare

	noimport_invoke_load chr$("GetUserNameA"), chr$("advapi32.dll"), addr buf, addr sz

	;вызов MessageBoxA с предварительной загрузкой библиотеки user32.dll
	noimport_invoke_load chr$("MessageBoxA"), chr$("user32.dll"), 0, addr buf, chr$("…јјј«№"), 0

	;kernel32.dll всегда в пам€ти, ее не надо предварительно грузить
	noimport_invoke chr$("ExitProcess"), chr$("kernel32.dll"), 0
ret
start ENDP
end start