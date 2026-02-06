; ??????????? DNS lookup - 32-???
bits 32

extern _WinExec@8
extern _ExitProcess@4

section .data
cmd db "nslookup microsoft.com 8.8.8.8",0

section .text
global _start

_start:
    ; WinExec(command, SW_SHOW)
    push 1            ; SW_SHOWNORMAL = 1
    push cmd
    call _WinExec@8
    
    ; ExitProcess(0)
    push 0
    call _ExitProcess@4