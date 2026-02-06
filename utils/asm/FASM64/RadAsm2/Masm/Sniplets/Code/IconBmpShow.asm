;Хэндл IDC_IMG_ICON получим
invoke GetDlgItem,HWin,IDC_IMG_ICON
mov hWinIco,eax
;Для загрузки иконки из файла(не из ресурса)либо из ресурса (LR_) нужно использовать LoadImage,
;LoadIcon - Загрузка только из РЕСУРСА по его Имени (lpstr ) или ID.
invoke LoadImage, hInstance,addr pszFullIconName, IMAGE_ICON, 0, 0, LR_LOADFROMFILE or LR_DEFAULTSIZE
mov hMyIcon,eax
invoke SendMessage,hWinIco,STM_SETIMAGE,IMAGE_ICON,hMyIcon
invoke DestroyIcon,hMyIcon		