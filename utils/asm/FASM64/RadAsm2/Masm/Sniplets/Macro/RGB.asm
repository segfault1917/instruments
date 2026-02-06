RGB MACRO red, green, blue
;You can make a COLORREF value in eax by using the following macro. 
;Note that the three values are BYTE in size.      
   xor eax, eax
   mov al, blue    ; blue
   rol eax, 8
   mov al, green   ; green
   rol eax, 8
   mov al, red     ; red
ENDM