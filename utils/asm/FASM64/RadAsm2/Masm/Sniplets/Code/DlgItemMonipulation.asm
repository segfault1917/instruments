DlgProc proc hWin:HWND,uMsg:UINT,wParam:WPARAM,lParam:LPARAM

    mov        eax,uMsg
    .if eax==WM_INITDIALOG
    ;##############sozdaem knopku ne ispolzuya resurs###########
                invoke CreateWindowEx,NULL, ADDR ButtonClassName,ADDR ButtonText,\;ButtonClassName db "button",0
                WS_CHILD or WS_VISIBLE or BS_DEFPUSHBUTTON,\;"button" - predefined control-class names, 
                                                            ;esli "edit" - budet edit 
                132,120,140,25,hWin,ButtonID,hInstance,NULL;ButtonID equ 1
        mov  hwndButton,eax
    ;###########################################################       
    .elseif eax==WM_COMMAND
    ;###########################################################
        mov        edx,wParam
        movzx    eax,dx
        shr        edx,16
        .if edx==BN_CLICKED
            .if eax==IDC_BTN_DOWN || ButtonID;"||" - logicheskoe ili otlichat' ot "or" - porazryadnaya operaziya 
                                             ;ili,ispol'zuyut dlya "sloszeniya" flagov i dr. naprimer: 
                                             ;invoke GlobalAlloc,GMEM_FIXED or GMEM_ZEROINIT, 32

                ;############Prostoy Podhod cherez ispolzovanie resursov (IDC_EDT_TOP - resurs)##############
                invoke GetDlgItemText,hWin,IDC_EDT_TOP,ADDR buffer,512;IDC_EDT_TOP - resurs                                        
                ;############################################################################################
                
                ;#####Standartny Podhod (mozhno obrabotat' lyuboe Win soobschenie, zdes' - WM_GETTEXT)#######
                ;invoke SendDlgItemMessage,hWin,IDC_EDT_TOP,WM_GETTEXT,512,ADDR buffer;analog GetDlgItemText
                ;############################################################################################
                
                ;#####Universalniy Podhod (mozhno obrabotat' lyuboe Win soobschenie, zdes' - WM_GETTEXT)#####
                ;invoke GetDlgItem,hWin,IDC_EDT_TOP;hwnd nashego EditText - IDC_EDT_TOP v eax :)
                ;invoke SendMessage,eax,WM_GETTEXT,512,ADDR buffer;analog GetDlgItemText
                ;############################################################################################
                invoke MessageBox,NULL,ADDR buffer,ADDR AppName,MB_OK
            .elseif eax==IDCANCEL
                invoke SendMessage,hWin,WM_CLOSE,NULL,NULL
            .endif
        .endif

    .elseif eax==WM_CLOSE
        invoke EndDialog,hWin,0
    .else
        mov        eax,FALSE
        ret
    .endif
    mov        eax,TRUE
    ret

DlgProc endp
