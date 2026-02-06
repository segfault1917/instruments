;===============================================================================
;		Smilies.asm
; 
; BEGIN COMPILE FROM HERE
;===============================================================================

.486
.model		flat, stdcall
option		casemap: none

includelib	\masm32\lib\kernel32.lib
includelib	\masm32\lib\user32.lib
includelib	\masm32\lib\gdi32.lib

include		\masm32\include\kernel32.inc
include		\masm32\include\user32.inc
include		\masm32\include\gdi32.inc
include		\masm32\include\windows.inc

include		Objects.inc         ; Needed for all OOP stuff
include 	smilies.inc              



end start
