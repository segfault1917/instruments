ZeroMemory          PROTO :DWORD,:DWORD

ZeroMemory proc uses edi lpMem, Len: DWORD
    cld
    mov     edi, lpMem
    mov     ecx, Len
    push    ecx    
    shr     ecx, 2
    xor     eax, eax
    rep stosd
    pop    ecx
    and     ecx, 3
    rep stosb
    ret
    nop
         ret
    nop
    ret
ZeroMemory endp

.data
DateBuf_tmp db 9 dup(0);
.code
invoke ZeroMemory, addr DateBuf_tmp, 9;sizeof DateBuf_tmp