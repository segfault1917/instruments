
bits 32
extern _WinExec@8
global _main

section .data
cmd db "nslookup microsoft.com 8.8.8.8",0

section .text
_main:
    push 1          ; SW_SHOWNORMAL
    push cmd
    call _WinExec@8
    ret