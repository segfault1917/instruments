.586 ;ноу коментс 
.model flat, stdcall
option casemap:none
include \masm32\include\windows.inc
include \masm32\include\user32.inc

includelib \masm32\lib\user32.lib

TxtFunc_1 PROTO :DWORD
TxtFunc_2 PROTO :DWORD
    szText MACRO Name, Text:VARARG
      LOCAL lbl
        jmp lbl
          Name db Text,0
        lbl:
      ENDM
.code
;В каждой библиотеке DLL есть функция DllMain. Эта функция предназначена для инициализации и 
;для очистки DLL – она обязательно вызывается при первом запуске библиотеки и при завершении ее работы 
DllMain proc hInst:HINSTANCE, reason:DWORD, reserved1:DWORD
    ;push    hInst;Дескриптор можно сохранить для доступа к ресурсом модуля библиотеки. 
    ;pop     hInstance;
szText LmTitle,"tstdll's LibMain Function"
.if reason == DLL_PROCESS_ATTACH
	szText ATTACHPROCESS,"PROCESS_ATTACH";Код - например выделить память (Alloc,Malloc)
	invoke MessageBox,NULL,ADDR ATTACHPROCESS,addr LmTitle,MB_OK
	mov eax,TRUE;Нужно возвращать TRUE, если инициализация удачна
	ret;If error at startup, return 0.System will abort loading DLL
.elseif reason == DLL_PROCESS_DETACH
	szText DETACHPROCESS,"PROCESS_DETACH";Код - например освободить память (Free)
	invoke MessageBox,NULL,addr DETACHPROCESS,addr LmTitle,MB_OK
.elseif reason == DLL_THREAD_ATTACH
    szText ATTACHTHREAD,"THREAD_ATTACH"
    invoke MessageBox,NULL,addr ATTACHTHREAD,addr LmTitle,MB_OK
.elseif reason == DLL_THREAD_DETACH
    szText DETACHTHREAD,"THREAD_DETACH"
    invoke MessageBox,NULL,addr DETACHTHREAD,addr LmTitle,MB_OK     
.endif
    ret
DllMain Endp
TxtFunc_1 proc lpzString:DWORD	
invoke	MessageBox,NULL,lpzString ,lpzString ,MB_OK	
	ret
TxtFunc_1 endp
TxtFunc_2 proc lpzString:DWORD
invoke	MessageBox,NULL,lpzString ,lpzString ,MB_OK		
	ret
TxtFunc_2 endp
end DllMain; Функция только одна, поэтому start:- вначале убрать и закончить end <Имя_стартовой_функции>
;Dll_0.def:################################################################################################
LIBRARY Dll_0
EXPORTS 				  ;entryname[=internalname] [@ordinal [NONAME]] [PRIVATE] [DATA]
	TxtFunc_1	
	TxtFunc_2	@2 NONAME;PRIVATE;Имя ф-ции не будет включено в таблицу экспорта,будет включен ординал-2
;##########################################################################################################