format PE console
entry start

section '.text' code readable executable
start:
    ; system("nslookup microsoft.com 8.8.8.8")
    push cmd
    call [system]
    
    ; exit(0)
    push 0
    call [ExitProcess]

section '.data' data readable writeable
cmd db 'nslookup microsoft.com 8.8.8.8',0

section '.idata' import data readable writeable
library kernel32, 'kernel32.dll',\
        msvcrt, 'msvcrt.dll'

import kernel32,\
    ExitProcess, 'ExitProcess'

import msvcrt,\
    system, 'system'