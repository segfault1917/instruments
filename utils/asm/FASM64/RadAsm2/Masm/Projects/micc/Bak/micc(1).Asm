format PE console
entry start

include 'win32a.inc'

section '.text' code readable executable
start:
    ; printf("Hello World!\n")
    push hello
    call [printf]
    
    ; Ожидаем нажатия
    call [getchar]
    
    ; exit(0)
    push 0
    call [ExitProcess]

section '.data' data readable writeable
hello db 'Hello World!',13,10,0

section '.idata' import data readable writeable
library kernel32, 'kernel32.dll',\
        msvcrt, 'msvcrt.dll'

import kernel32,\
    ExitProcess, 'ExitProcess'

import msvcrt,\
    printf, 'printf',\
    getchar, 'getchar'