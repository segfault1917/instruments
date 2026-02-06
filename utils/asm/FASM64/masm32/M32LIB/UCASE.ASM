; #########################################################################

;    ---------------------------------------------------------------
;    Part of this module has been optimised by Alexander Yackubtchik
;    ---------------------------------------------------------------

    .486
    .model flat, stdcall  ; 32 bit memory model
    option casemap :none  ; case sensitive

    .code

; #########################################################################

ucase proc text:DWORD

  ; -----------------------------
  ; converts string to upper case
  ; invoke ucase,ADDR szString
  ; -----------------------------

    mov edx, text

  ucSt:
    mov al, [edx]       ; load byte into al
    cmp al, "a"
    jb @F               ; jump if less than ascii "a"
    cmp al, "z"
    ja @F               ; jump if greater than ascii "z"
    sub al, 32          ; else if lowercase, sub 32 to make uppercase
  @@:
    mov [edx], al       ; write byte to address in edx
    lea edx, [edx + 1]  ; increment byte position in edx
    cmp al, 0           ; exit on zero terminator
    jne ucSt

    ret

ucase endp

; #########################################################################

end
