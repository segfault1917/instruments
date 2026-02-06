WinMain		 	PROTO STDCALL	:DWORD, :DWORD, :DWORD, :DWORD
WndProc		 	PROTO STDCALL	:DWORD, :DWORD, :DWORD, :DWORD
DrawProc		PROTO STDCALL
Initialization	PROTO STDCALL	:DWORD
Cleanup			PROTO STDCALL


include		random.inc
include		data.asm
include		CSprite.asm	
include		CSmiley.asm
include		window.asm
include		drawproc.asm
include		codeparts.asm