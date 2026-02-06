Win32 App
tmp1
WinMain and  WndProc as main funcs. INCLUDE WIN32AX.INI (with .if)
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
7=0,0,"$E\x32\x32dbg",5
[MakeFiles]
0=tmp1.rap
1=tmp1.rc
2=tmp1.asm
3=tmp1.obj
4=tmp1.res
5=tmp1.exe
6=tmp1.def
7=tmp1.dll
8=tmp1.txt
9=tmp1.lib
10=tmp1.mak
11=tmp1.hla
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
tmp1.Asm
;####################################################
format PE GUI 4.0;format PE GUI 4.0 at 13150000h

entry MyEntry

include '%fasminc%\win32ax.inc'

include 'tmp1.inc'

;####################################################
section '.code' code readable executable

MyEntry:
	invoke GetModuleHandle,NULL
	mov 	[hInstance],eax
	invoke GetCommandLine
	mov    	[CommandLine],eax
	
	stdcall	WinMain, [hInstance],NULL,[CommandLine], SW_SHOWDEFAULT
	;stdcall [ExitProcess],eax;Можно	
	;stdcall ExitProcess,eax;Можно	
	invoke ExitProcess,eax	

proc WinMain  hInst,hPrevInst,CmdLine,CmdShow
;proc WinMain  hInst:DWORD,hPrevInst:DWORD,CmdLine:DWORD,CmdShow:DWORD;Можно и так - DWORD в процедуре Win32 по умолчанию
;wc WNDCLASS 0, WindowProc, 0, 0, NULL, NULL, NULL, COLOR_BTNFACE + 1, NULL, _class
	local wc:WNDCLASSEX
	local msg:MSG
	local hwnd:DWORD
	
	mov   [wc.cbSize],sizeof.WNDCLASSEX
	mov   [wc.style], CS_HREDRAW or CS_VREDRAW
	mov   [wc.lpfnWndProc],WndProc
	mov   [wc.cbClsExtra],NULL
	mov   [wc.cbWndExtra],NULL
	push  [hInstance]
	pop   [wc.hInstance]
	mov   [wc.hbrBackground],COLOR_BTNFACE+5;поменяем цвет фона
	mov   [wc.lpszMenuName],NULL
	mov   [wc.lpszClassName],ClassName
	
	invoke LoadIcon,NULL,IDI_APPLICATION
	mov   [wc.hIcon],eax
	mov   [wc.hIconSm],eax
	
	invoke LoadCursor,NULL,IDC_ARROW
	mov   [wc.hCursor],eax
	
	invoke RegisterClassEx,addr wc
	invoke CreateWindowEx,NULL, ClassName, AppName,\
           WS_OVERLAPPEDWINDOW,CW_USEDEFAULT,\
           CW_USEDEFAULT,CW_USEDEFAULT,CW_USEDEFAULT,NULL,NULL,\
           [hInst],NULL
	mov   [hwnd],eax
	
	invoke ShowWindow, [hwnd],SW_SHOWNORMAL
	invoke UpdateWindow, [hwnd]
	
	.while TRUE
		invoke GetMessage, addr msg,NULL,0,0
		or	eax,eax
		jz	@F;.break
		invoke TranslateMessage, addr msg
		invoke DispatchMessage, addr msg
	.endw
		@@:;end_loop
		
	mov     eax,[msg.wParam]
	ret
endp

proc WndProc  hWnd, uMsg, wParam, lParam
	
	.if [uMsg]=WM_DESTROY
		invoke PostQuitMessage,NULL
	.elseif [uMsg]=WM_CREATE
		;
	.else
		invoke DefWindowProc,[hWnd],[uMsg],[wParam],[lParam]		
		ret
	.endif
	
	xor eax,eax
	ret
endp

;####################################################
;include '2.inc';Можно инклуд не в начале, а здесь :)
;####################################################
section '.idata' import data readable writeable

  library 	kernel, 'KERNEL32.DLL',\
	  		user,   'USER32.DLL'

  ;Import  *.inc (short):		
  ;include 'api\kernel32.inc'
  ;include 'api\user32.inc'
			
  ;Import   Func Names (full):	
  import  	kernel,\
  				GetModuleHandle,'GetModuleHandleA',\
  				ExitProcess,	 'ExitProcess',\
  				GetCommandLine,	 'GetCommandLineA'

  import  	user,\
              	RegisterClassEx,    'RegisterClassExA',\
               	CreateWindowEx,     'CreateWindowExA',\
               	DefWindowProc,      'DefWindowProcA',\
               	LoadCursor,         'LoadCursorA',\
               	LoadIcon,           'LoadIconA',\
               	GetMessage,         'GetMessageA',\
               	TranslateMessage,   'TranslateMessage',\
               	DispatchMessage,    'DispatchMessageA',\
               	PostQuitMessage,    'PostQuitMessage',\
               	UpdateWindow,    	'UpdateWindow',\
               	ShowWindow,    		'ShowWindow'
			;
;section '.rsrc' resource from '2.res' data readable
;При ошибке "error: file not found" компелируем ресурсы:
;Main Menu-> Make -> Compile RC (Shift+F5).
[*ENDTXT*]
[*BEGINTXT*]
tmp1.Inc
;####################################################
section '.data' data readable writeable

ICO_MAIN	equ 100	;Не забудьте иконку добавить c ID 100 (Resource->Resource Files->add->icon)

ClassName 	db "MainWinClass",0
AppName  	db "Main Window",0

hInstance	dd ?
CommandLine dd ?

hIcon 		dd ?

;lpszTest		db "TEST!",0;если раскомментировать - увеличится размер файла (dd ? - неициализированные даннын добавяться)
;####################################################
[*ENDTXT*]
[*BEGINTXT*]
tmp1.Txt
WinAppSimple32ax - Win32 Simple app with WinMain and  WndProc as main funcs. INCLUDE WIN32AX.INI (with .if).
Обращайте внимание на закоментированные строки. Оставлены для примера.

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
