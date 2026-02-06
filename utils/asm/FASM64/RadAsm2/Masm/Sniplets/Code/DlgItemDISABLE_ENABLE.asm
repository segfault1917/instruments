Tab5Proc proc hWin:HWND,uMsg:UINT,wParam:WPARAM,lParam:LPARAM
push hWin
pop hWin5

invoke GetDlgItem,hWin5,IDC_BTN5_1
invoke EnableWindow,eax,FALSE	

invoke GetDlgItem,hWin5,IDC_CHK5_1
invoke EnableWindow,eax,FALSE	

Cи:-----------------------------------------------------------------------
LONG WINAPI WndProc(HWND hwnd, UINT Message, WPARAM wparam, LPARAM lparam)
{
    switch (Message){
    case WM_COMMAND:
        // Если мы нажали на checkbox'е.
        if(LOWORD(wparam)==10001)
        {
            // Получаем HWND нашего chechbox'а.
            HWND hwndCheck = GetDlgItem(hwnd, 10001);
            // Выясняем текущее состояние chechbox'а.
            LRESULT res = SendMessage (hwndCheck, BM_GETCHECK, 0, 0);
            // Если галочка стоит.
            if(res == BST_CHECKED)
            {
                SetWindowText(hwnd, "Checked");
            }
            // Если галочка не стоит.
            if(res == BST_UNCHECKED)
            {
                SetWindowText(hwnd, "Unchecked");
            }
        }
        ...
Cи:-----------------------------------------------------------------------