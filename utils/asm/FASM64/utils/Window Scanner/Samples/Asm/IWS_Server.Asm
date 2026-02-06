.386
.model flat, stdcall  ;32 bit memory model
option casemap :none  ;case sensitive

include IWS_Server.inc

MAIN_ICON   equ 100
IDD_DIALOG1 equ 101
IDC_STC2    equ 1002
IDC_BTN1    equ 1003

IWS_        equ 4957535Fh
IWS_SEND_DATA equ 4957535Eh


.data

IWS_IPC_MESSAGE db 'InqSoft Window Scanner IPC Message',0
msg_ID dd 0
Handle_from_IWS dd 0

HexMask db '%8.8X',0
szMNE db 'Can''t register message for IPC',0
szERROR db 'Error',0

.data?

txtBuf db 10 dup(?)

.code

Init_IPC_Engine proto

start:

        invoke GetModuleHandle,NULL
        mov hInstance,eax
        invoke Init_IPC_Engine
        .if !msg_ID
          invoke MessageBox,0,ADDR szMNE,ADDR szERROR,MB_ICONERROR
          jmp _exit
        .endif

    invoke InitCommonControls
        invoke DialogBoxParam,hInstance,IDD_DIALOG1,NULL,addr DlgProc,NULL
       _exit:
        invoke ExitProcess,0

;########################################################################

Init_IPC_Engine proc

        invoke RegisterWindowMessage,ADDR IWS_IPC_MESSAGE
        mov msg_ID,eax
        ret

Init_IPC_Engine endp

DlgProc proc hWin:HWND,uMsg:UINT,wParam:WPARAM,lParam:LPARAM

        mov eax,uMsg
        .if eax==WM_INITDIALOG
         invoke LoadIcon,hInstance,100
         invoke SendMessage,hWin,WM_SETICON,1,eax

        .elseif eax==msg_ID
         .if wParam==IWS_
           push lParam
           pop Handle_from_IWS
           invoke wsprintf,ADDR txtBuf,addr HexMask,lParam
           invoke SetDlgItemText,hWin,IDC_STC2,ADDR txtBuf
         .endif

        .elseif eax==WM_COMMAND
         .if wParam==IDC_BTN1
          .if Handle_from_IWS
           invoke SendNotifyMessage,Handle_from_IWS,WM_CLOSE,0,0
           xor eax,eax
           mov Handle_from_IWS,eax
          .endif
         .endif
        .elseif eax==WM_CLOSE
           invoke EndDialog,hWin,0
        .else
           mov eax,FALSE
           ret
        .endif
        mov             eax,TRUE
        ret

DlgProc endp

end start
