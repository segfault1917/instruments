;#########################################################################
;8.1.4 Удаляем SEH-фрейм
; SafePlace:
     assume fs:nothing
     pop fs:[0]
     add esp, sizeof DWORD
     assume fs:error
;#########################################################################
;#########################################################################
GetKernelSEH proc
assume fs:flat;для масма обязательно. По умолчанию assume fs:err
mov eax,dword ptr fs:[0];в eax - указатель на структуру ERR
NextElem:
cmp dword ptr [eax],-1;последний элемент
je Yes
mov eax,dword ptr [eax]
jmp NextElem
Yes:;если пришли к последнему элементу
mov eax,[eax+4]
ret 
GetKernelSEH endp
;#########################################################################
