;================================================================
; These value names are from the list of possible events for the
; WM_DEVICECHANGE message, and the values are from Dbt.h, both
; from the Windows Server 2003 PSDK.
;================================================================
DBT_DEVNODES_CHANGED equ 0007h
DBT_QUERYCHANGECONFIG equ 0017h
DBT_CONFIGCHANGED equ 0018h
DBT_CONFIGCHANGECANCELED equ 0019h
DBT_DEVICEARRIVAL equ 8000h
DBT_DEVICEQUERYREMOVE equ 8001h
DBT_DEVICEQUERYREMOVEFAILED equ 8002h
DBT_DEVICEREMOVEPENDING equ 8003h
DBT_DEVICEREMOVECOMPLETE equ 8004h
DBT_DEVICETYPESPECIFIC equ 8005h
DBT_CUSTOMEVENT equ 8006h
DBT_USERDEFINED equ 0ffffh
DBT_DEVTYP_VOLUME    equ	2h

DEV_BROADCAST_HDR STRUCT
dbch_size  DWORD  	?
dbch_devicetype	DWORD  ?
dbch_reserved  DWORD  ?
DEV_BROADCAST_HDR ENDS


DEV_BROADCAST_VOLUME STRUCT
dbcv_size    DWORD  	?
dbcv_devicetype  DWORD  	?
dbcv_reserved  	DWORD  	?
dbcv_unitmask  	DWORD  	?
dbcv_flags    DWORD  	?
DEV_BROADCAST_VOLUME ENDS

.const
;DBT_DEVICEARRIVAL  equ 8000h
;DBT_DEVICEREMOVECOMPLETE equ 8004h
;DBT_DEVTYP_VOLUME    equ	2h

.data
szDrivePath    db "%c:\\%s",0

.code

local dbt_h : DEV_BROADCAST_HDR
local dbt_v	: DEV_BROADCAST_VOLUME

if uMsg == WM_INITDIALOG

 .elseif uMsg == WM_DEVICECHANGE
 	.if wParam == DBT_DEVICEARRIVAL
   mov	ebx, lParam
   assume ebx:ptr DEV_BROADCAST_HDR
   .if [ebx].dbch_devicetype == DBT_DEVTYP_VOLUME 
   	invoke SetDlgItemText,hWnd, IDC_INFO,CTEXT ("USB-Drive found")
   	mov edx,lParam
   	assume edx:ptr DEV_BROADCAST_VOLUME
   	invoke GetVolumeName,[edx].dbcv_unitmask
   	push eax
   	invoke wsprintf,offset szBuf,offset szDrivePath,eax,0
   	invoke GetDriveType,offset szBuf
   	.if eax == DRIVE_REMOVABLE
     invoke Sleep, 1500
     pop eax
     invoke SetDlgItemText,hWnd, IDC_INFO,offset szBuf
   	.endif
   	assume edx:nothing
   .endif
   assume ebx:ptr nothing
 	.elseif wParam == DBT_DEVICEREMOVECOMPLETE
   invoke SetDlgItemText,hWnd, IDC_INFO,CTEXT ("USB-Drive Removed")
 	.endif

GetVolumeName proc flag:DWORD
 push esi
 push ecx
 mov ecx, 26
 mov esi,flag
 @@:
 test esi,1h
 jnz @f
 shr esi,1h
 dec	ecx
 test ecx,ecx
 jnz	@b
 @@:
 mov eax,5Bh
 sub eax,ecx
 pop ecx
 pop esi
 ret
GetVolumeName endp