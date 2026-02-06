;Можно выделить пять основных команд для работы со строками. К этим командам относятся:
;movs — команда для перемещения строки данных из одного участка памяти в другой (ESI и EDI);
;lods — команда загрузки строки, адрес которой указан в регистре ESI, в регистр-аккумулятор ЕАХ (АХ, AL);
;stos — команда сохранения содержимого регистра ЕАХ (АХ, AL) в памяти по адресу, указанному в регистре EDI;
;cmps — команда сравнения строк, расположенных по адресам, содержащимся в регистрах ESI и EDI;
;scas — команда сканирования строк. Сравнивает содержимое регистра ЕАХ (АХ, AL) с содержимым памяти, определяемым регистром EDI.
;Каждая команда обработки строк имеет три допустимых формата. Например, команда movs может иметь одно из представлений: movsb, movsw,movsd.
;Часто используется копирования строк, конкатенации, поиска элементов, сравнения строк и заполнения области памяти определенными значениями
;копирование строки srcStr в dstStr
mov ECX, lenStr 
lea ESI, srcStr 
lea EDI, dstStr
next: 
lodsb 
stosb 
loop   next
;Предыдущую программу можно упростить, если вместо двух команд lodsb и stosb использовать команду
; копирования строк movsb с префиксом повторения rep.
srcStr	DB    "This  text  is  copied to dstStr",   0
lenStr	EQU $-srcStr
dstStr	DB    64  DUP   ('   ')
cld
mov	ECX, lenStr
lea	ESI, srcStr
lea	EDI, dstStr
rep	movsb
;Префикс rep использует в качестве параметра содержимое регистра ЕСХ. В остальном же программа работает аналогично предыдущему примеру.
;содержимое целочисленного массива SARRAY копируется в массив DARRAY. 
SARRAY	DD 245,   11,   -34,   56,   7,   19
LEN_SARRAY     DD   ($-SARRAY)/4
DARRAY	DD  16  DUP   (0)
cld
mov	ECX,   DWORD PTR LEN_STR 
lea ESI, SARRAY 
lea EDI, DARRAY 
rep movsd
;Команда movs может использоваться для еще одной весьма полезной операции над двумя строками. Эта операция называется конкатенацией.
Src	DB	"SOURCE STRING", 0
LenSrc	DD	$-Src
Dst	DB	"DEST STRING + ", 16 DUP (?)
LenDst	DD	$-Dst-16
cld
mov	ECX, DWORD PTR LenSrc
lea	ESI, Src
lea	EDI, Dst
add	EDI, LenDst
rep	movsb
; вывод содержимого строки Dst на экран
push	EBX
mov	EBX, offset Dst
mov	ECX, LenDst
add	ECX, 16
call	write_con
pop	EBX
;Другой распространенной операцией над строками и массивами является сравнение.
SRC	DB  "STRING 1 "
LSRC	EQU $-SRC
DST	DB  "STRING 1"
LOST	EQU $-DST
FLAG	DD  0
cld
lea	ESI, SRC
lea	EDI, DST
mov	ECX, LSRC
mov	EDX, LOST
crop	ECX, EDX
je	next_check
jmp	continue
next_check:
repe	cmpsb
je	equal
mov	EAX, FLAG
jmp	continue
equal:
mov	FLAG, 1
continue:
;заполнить, например, символьную строку пробелами
SRC    DB "Эта строка будет заполнена пробелами" 
LSRC   EQU $-SRC
cld
mov	AL, ' '
mov	ECX, LSRC
lea	EDI, SRC
rep	stosb
;
;
lea esi,WFD.cFileName
lodsw		; get first two chars in ax

.................AX!=02E2Eh && AX!=0002Eh && AX!=0h ; '..' and '.' and 0h   0-если нет доступа к директории, но директория есть!
......	
sub esi,2		; undo the lodsw