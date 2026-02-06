lea esi,WFD.cFileName
lodsw		; get first two chars in ax

.................AX!=02E2Eh && AX!=0002Eh && AX!=0h ; '..' and '.' and 0h   0-если нет доступа к директории, но директория есть!
......	
sub esi,2		; undo the lodsw