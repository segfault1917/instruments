;#########LOCAL#########################
RECT STRUCT;WINDOWS.INC
  left    dd      ?
  top     dd      ?
  right   dd      ?
  bottom  dd      ?
RECT ENDS
MAX_PATH  eqe	256
;#######################################
	local	va:DWORD
	local	pa[2]:DWORD
	LOCAL lpKeyState[256] :BYTE
	LOCAL rect:RECT;
	LOCAL buffer[MAX_PATH]	:BYTE ;buffer db MAX_PATH dup (?) 	
