rem @echo off
cls
echo.
echo        Assembling the library.
echo.
\masm32\bin\ml /c /coff "colordlg.asm
rem \masm32\bin\ml /c /coff @fpulib.rsp
\masm32\bin\link -lib *.obj /out:baumanets.lib
echo.
del *.obj
echo.
echo.
dir *.*

pause
