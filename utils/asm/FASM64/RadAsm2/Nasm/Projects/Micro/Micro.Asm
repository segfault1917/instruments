; DNS через system() - ~1.5KB
format PE console
entry start

include 'win32a.inc'

section '.text' code readable executable
start:
    ; system("nslookup microsoft.com 8.8.8.8")
    push cmd
    call [system]
    
    ; exit(0)
    push 0
    call [exit]

section '.data' data readable writeable
cmd db 'nslookup microsoft.com 8.8.8.8',0

section '.idata' import data readable writeable
library msvcrt, 'msvcrt.dll',\
        kernel32, 'kernel32.dll'

import msvcrt,\
    system, 'system',\
    exit, 'exit'

import kernel32,\
    ExitProcess, 'ExitProcess'