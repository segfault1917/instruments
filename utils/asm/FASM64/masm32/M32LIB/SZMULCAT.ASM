; #########################################################################

;        -------------------------------------------------------
;        This module has been written by Alexander Yackubtchik
;        -------------------------------------------------------

    .386
    .model flat, stdcall  ; 32 bit memory model
    option casemap :none  ; case sensitive

    .code

; #########################################################################

szMultiCat proc C pcount:DWORD,lpBuffer:DWORD,args:VARARG

    push esi
    push edi

    mov edi,lpBuffer
    xor ecx,ecx
    lea edx,args
    dec edi
  @@:
    inc edi
    mov al,[edi]
    or al,al
    jne @B
  newstr:
    dec edi
    mov esi,[edx][ecx*4]
  @@:
    inc edi
    mov al,[esi]
    mov [edi],al
    inc esi
    or al,al
    jne @B
    inc ecx
    cmp ecx,pcount
    jne newstr

    pop edi
    pop esi

    ret

szMultiCat endp

; #########################################################################

end