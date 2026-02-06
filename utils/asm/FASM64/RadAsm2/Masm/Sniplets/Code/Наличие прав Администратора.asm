;проверка на наличие прав Администратора 
        invoke OpenSCManager, NULL, NULL, SC_MANAGER_ALL_ACCESS 
        or eax,eax 
        jnz admin 
        invoke GetDlgItem, hWnd, IDC_SETUP_START
        invoke EnableWindow,eax,FALSE                                    
        invoke  SetDlgItemText,hWnd, IDC_MESSAGE, ADDR ErrNotAdminRight ; сообщение об ошибке
        jmp short next
        admin: 
....................