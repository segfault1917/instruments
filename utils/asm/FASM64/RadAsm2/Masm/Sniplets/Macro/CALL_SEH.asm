CALL_SEH MACRO
;Обход дизасмов, отладчиков, авирей через SEH
;Вызывает ошибку и задает обработчик ошибки в exceptionhandler: 
	call setupSEH           
	exceptionhandler: 
	mov esp,[esp+8] ; Ошибка дает нам  старый ESP в [ESP+8] 			
	jmp @F
		assume fs:nothing;для масма обязательно. По умолчанию assume err
		setupSEH:             
		push dword ptr fs:[0] 	; Push'им оригинальный  обработчик     SEH 
		mov fs:[0],esp 			; И помещаем новый (который  находится после первого call) 
		mov ebx,0BFF70000h 		; Пытаемся писать в ядро (что 
		mov eax,012345678h 		; вызовет исключение) 
		xchg eax,dword ptr[ebx] 
		assume fs:error
	@@:
ENDM