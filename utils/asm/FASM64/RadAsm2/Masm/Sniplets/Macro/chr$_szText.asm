.386
.model flat,stdcall
option casemap:none
include \masm32\include\windows.inc
include \masm32\macros\macros.asm

uselib kernel32, user32

.code
main:
invoke MessageBox, 0, chr$("Hello, world!"), chr$("Caption"), 0
invoke ExitProcess, 0

end main