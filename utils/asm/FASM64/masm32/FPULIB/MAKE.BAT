@echo off

echo        Assembling library modules.
echo.
\masm32\bin\ml /c /coff *.asm
\masm32\bin\lib *.obj /out:fpu.lib

echo.
del *.obj
copy        fpu.lib \masm32\lib\fpu.lib
copy        fpu.inc \masm32\include\fpu.inc
echo.
echo        FPU.LIB and FPU.INC have been copied
echo        to the LIB and INCLUDE directories.
echo.
@echo off
