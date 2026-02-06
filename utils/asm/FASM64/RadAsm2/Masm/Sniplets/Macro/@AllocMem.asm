@AllocMem macro szName: REQ, dwSize: REQ
        .data?
                szName          db      dwSize dup(?)
endm

