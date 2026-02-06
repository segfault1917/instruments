
; MSVCRT.INC


fopen PROTO C :DWORD, :DWORD
fprintf PROTO C :DWORD, :VARARG
fflush PROTO C :DWORD
fclose PROTO C :DWORD

free PROTO C :DWORD
malloc PROTO C :DWORD
iob_func PROTO C 
atoi PROTO C :DWORD
vsnprintf PROTO C :DWORD, :DWORD, :DWORD,  :VARARG
getc PROTO C :DWORD
printf PROTO C  :DWORD, :VARARG
security_check_cookie PROTO :DWORD 
;ssl_tmp.exe : fatal error LNK1120: 8 unresolved externals
