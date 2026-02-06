;#######M32LIB #####DisplayBmp###DisplayIcon############################################
include MASM32.INC	   ;!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
includelib MASM32.LIB ;!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
DlgProc proc hWin:HWND,uMsg:UINT,wParam:WPARAM,lParam:LPARAM

	mov		eax,uMsg
	.if eax==WM_INITDIALOG
	;invoke DisplayBmp,hWin,IDC_IMG1,100,100,NULL;kak pravilo zdec' !!! 
	.elseif eax==WM_COMMAND
		mov		edx,wParam
		movzx	eax,dx
		shr		edx,16
	
		.if edx==BN_CLICKED
			.if eax==IDC_BTN1
			;IDC_IMG1 BITMAP img\Blue Sphere.bmp
			invoke MessageBox,NULL,addr txt,addr capt,MB_OK;IDC_BTN1 equ 1002
			invoke DisplayBmp,hWin,IDC_IMG1,100,100,NULL;IDC_IMG1 equ 1001, i zapolnit' Project->Resource
			;takzhe i DisplayIcon, tolko IDC_IMG1 ICON img\Blue Sphere.ico (ikonka)
			
			.endif
		.endif

	.elseif eax==WM_CLOSE
		invoke EndDialog,hWin,0
	.else
		mov		eax,FALSE
		ret
	.endif
	mov		eax,TRUE
	ret

DlgProc endp