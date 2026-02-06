LOCAL pMemory_1:DWORD
LOCAL hMemory_1:DWORD
LOCAL pMemory_2:DWORD
LOCAL pMemory_3:DWORD
		;Два вида использования GlobalAlloc(наиболее предпочтительно, так как Windows средствами)
;1. Стандартный:############################################################################
invoke GlobalAlloc,GMEM_MOVEABLE or GMEM_ZEROINIT,MEMSIZE
mov  hMemory_1,eax
invoke GlobalLock,hMemory_1
mov  pMemory_1,eax
		;........(Например -  invoke ReadFile,hFile,pMemory_1,MEMSIZE-1,ADDR SizeReadWrite,NULL)
invoke GlobalUnlock,pMemory_1
invoke GlobalFree,hMemory_1
;2. Короткий (Упрощенный):#####################################################################
		;Вышеуказанный метод может быть упpощен использованием флага GMEM_FIXED пpи вызове GlobalAlloc. Если вы используете этот флаг, 
		;возвpащаемое значение от Global/LocalAlloc будет указателем на заpезеpвиpованный блок памяти,
		;а не хэндл этого блока. Вам не надо будет вызывать Global/LocakLock вы сможете пеpедать указатель 
		;Global/LocalFree без пpедваpительного вызова Global/LocalUnlock.:
invoke  GlobalAlloc,GMEM_ZEROINIT or GMEM_FIXED,FileSize;
mov pMemory_2,eax
		;........(Например -  invoke ReadFile,hFile,pMemory_2,MEMSIZE-1,ADDR SizeReadWrite,NULL)
invoke GlobalFree,pMemory_2
;2. Используя библиотеку MASM32 (Не совсем желательно):##################################################
include masm32.inc
includelib masm32.lib

invoke Alloc,MEMSIZE;;### SEE - NOTE5: ### the same way that the C Library malloc function
mov pMemory_3,eax
		;........(Например -  invoke ReadFile,hFile,pMemory_3,MEMSIZE-1,ADDR SizeReadWrite,NULL)
invoke Free,pMemory_3;
;######################################################################################