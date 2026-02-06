\masm32\bin\ml /c /coff ddtest.asm
\masm32\bin\rc /r rsrc.rc
\masm32\bin\link /subsystem:windows ddtest.obj rsrc.res
