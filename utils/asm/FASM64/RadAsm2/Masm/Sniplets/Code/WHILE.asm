MsgCycle proc
;Эта функция будет сама по себе отрабатывать сообщения окна (WM_).
;Но к сожалению не все... - так как окно не создается.
LOCAL msg:MSG; <>
invoke GetModuleHandle,NULL

.WHILE TRUE;Бесконечный цикл
invoke GetMessage,addr msg,NULL,0,0;If the function retrieves the WM_QUIT message, the return value is zero. 
;;If there is an error, the return value is -1.For example, the function fails if hWnd is an invalid window handle.	
.BREAK .IF (!eax)	;.IF eax==0;WM_QUIT
.BREAK .IF (eax==-1);an error 
	.IF msg.message ==WM_RBUTTONDOWN;WM_CHANGECBCHAIN;
	invoke MessageBox,NULL,addr TempText,addr TempText,MB_OK;IDC_BTN1 equ 1002
.BREAK;invoke ExitProcess,NULL;ВЫЙТИ
	.ELSEIF msg.message ==WM_LBUTTONDOWN;WM_DRAWCLIPBOARD;WM_LBUTTONDOWN;
	invoke MessageBox,NULL,addr TempText,addr TempText,MB_OK;IDC_BTN1 equ 1002
	.ENDIF
	invoke TranslateMessage,addr msg
	invoke DispatchMessage,addr msg	
.ENDW
invoke ExitProcess,NULL;ВЫЙТИ
	ret
MsgCycle endp