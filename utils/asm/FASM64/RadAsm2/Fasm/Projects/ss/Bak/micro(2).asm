format PE GUI 4.0
entry start

section '.text' code readable executable
start:
    ; WinExec("nslookup microsoft.com 8.8.8.8", SW_SHOW)
    push 1
    push cmd
    call [WinExec]
    
    ; ExitProcess(0)
    push 0
    call [ExitProcess]

section '.data' data readable writeable
cmd db 'nslookup microsoft.com 8.8.8.8',0

section '.idata' import data readable writeable
library kernel32, 'kernel32.dll',\
        user32, 'user32.dll'

import kernel32,\
    ExitProcess, 'ExitProcess'

import user32,\
    WinExec, 'WinExec'