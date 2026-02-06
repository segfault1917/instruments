@AllocStr macro szName: REQ, szData: REQ
        .data
                szName          db      szData,0
                &szName&Len     equ     @CatStr(%@SizeStr(szData)-2)
endm

