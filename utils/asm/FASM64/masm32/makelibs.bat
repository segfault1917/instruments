@echo off

cls
@echo.
@echo.
@echo This operation performs the following actions,
@echo.
@echo       1. Builds the IMPORT Libraries for system API calls.
@echo.
@echo       2. Builds the MASM32 static library.
@echo.
@echo       3. Builds the FPULIB static library.
@echo.
@echo       4. Installs the VKdebug files into MASM32.
@echo.
@echo ------------------------------------
@echo Press any key to build the libraries
@echo ------------------------------------
@echo.
pause > nul

cd include
call bldlibs.bat
cd ..
cd m32lib
call make.bat
cd ..
cd fpulib
call make.bat
cd ..
cd vkdebug
call setup.bat
cd ..

cls
@echo.
@echo.
@echo The library building operations are now complete,
@echo please close this console window.