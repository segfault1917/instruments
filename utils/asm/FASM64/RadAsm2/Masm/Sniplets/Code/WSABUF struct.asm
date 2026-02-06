;STRUCT DEFINES

WSAEVENT typedef HANDLE

WSAOVERLAPPED struct
    Internal DWORD ?
    InternalHigh DWORD ?
    an_Offset DWORD ?
    OffsetHigh DWORD ?
    hEvent WSAEVENT ?
WSAOVERLAPPED ends

WSABUF struct
    len DWORD ?
    buf DWORD ?
WSABUF ends

;END STRUCT DEFINE

;DATA
  
  wbuff WSABUF <>    
