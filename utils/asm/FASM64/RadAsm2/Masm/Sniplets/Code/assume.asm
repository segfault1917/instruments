assume edx:ptr IMAGE_DOS_HEADER

mov eax,edx;!!????!!!!integer(Code)
add eax,[edx].e_lfanew;PImageDosHeader(Code)._lfanew
add eax,sizeof IMAGE_FILE_HEADER;SizeOf(TImageFileHeader)
add eax,sizeof DWORD;SizeOf(dword)

assume edx:nothing

assume eax:ptr IMAGE_OPTIONAL_HEADER32
mov edx, [eax].SizeOfImage
mov InjectSize,edx

assume eax:nothing

Но можно и так:
mov eax,(hostent ptr [eax]).h_list;