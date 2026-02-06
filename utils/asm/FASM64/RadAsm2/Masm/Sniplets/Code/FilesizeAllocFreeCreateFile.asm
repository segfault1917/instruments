include masm32.inc
includelib masm32.lib
;Alloc       PROTO :DWORD;method allocates a memory block in essentially the same way that the C Library malloc function does.
;Free        PROTO :DWORD;iFree frees a block of memory that was allocated by Alloc
invoke CreateFile,addr szFileName,GENERIC_READ or GENERIC_WRITE,FILE_SHARE_READ or FILE_SHARE_WRITE,NULL,\
OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL, NULL;or FILE_FLAG_DELETE_ON_CLOSE  ...;открываем файл
include masm32.inc
includelib masm32.lib
;Alloc PROTO :DWORD; Free   PROTO :DWORD;
;method allocates a memory block in essentially the same way that the C Library malloc function does.

.if eax==INVALID_HANDLE_VALUE
	invoke MessageBox,NULL,addr ErrorCreateFile_7, addr ErrorCreateFile_7,MB_OK
	jmp @F
	.else
	mov hFile,eax	
.endif				
invoke filesize,addr szFileName;(MASM32 lib)filesize proc lpszFileName:DWORD 
;If the return value is minus one (-1) then the file does not exist, 
;otherwise eax returns the size of the file in bytes.
.if eax== -1
	invoke MessageBox,NULL,addr ErrorCreateFile_7, addr ErrorCreateFile_7,MB_OK
	jmp @F
.else
	mov file_size,eax	
.endif			
	;после получения размера файла выделим память для копирования его содержания 
	invoke Alloc,file_size;;### SEE - NOTE5: ### the same way that the C Library malloc function
.if eax==NULL
	invoke MessageBox,NULL,addr ErrorMalloc_8, addr ErrorMalloc_8,MB_OK
	jmp @F
	.else
	mov lpAlocatedMem,eax	
.endif
	;Устанавливаем file pointer на начало файла
	invoke SetFilePointer,hFile,0,NULL,FILE_BEGIN
	;скопируем содержимое файла в память
	invoke ReadFile,hFile,lpAlocatedMem,file_size,addr lpNumberOfBytesRead ,NULL

	;invoke MessageBox,NULL,lpAlocatedMem, addr ErrorMalloc_8,MB_OK
	;ищем смещение IniData: в открытом и спроецированном в память файле								
	invoke BinSearch,0,lpAlocatedMem,file_size,offset IniDataText,8 
	;	..............................................................
	invoke CloseHandle,hFile
	invoke Free,lpAlocatedMem;
	@@:;cancel pressed