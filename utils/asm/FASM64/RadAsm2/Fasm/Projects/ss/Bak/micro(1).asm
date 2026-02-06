format binary as 'exe'
org 0x400000

; DOS Header
db 'MZ'                    ; e_magic
dw 0                      ; e_cblp
; ... остальные поля ...

; PE Header
db 'PE',0,0               ; Signature
dw 0x014C                 ; Machine (i386)
; ... нужно заполнить все поля ...

; Код
mov eax, 0x77E6A3B3      ; Адрес WinExec в Windows XP
push 1
push cmd
call eax

push 0
mov eax, 0x7C81CAFA      ; Адрес ExitProcess
call eax

cmd db 'nslookup microsoft.com 8.8.8.8',0