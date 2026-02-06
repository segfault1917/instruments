ml /c /coff /Cp asmcut.asm
rc asmcut.rc
link /subsystem:windows asmcut.obj asmcut.res cutfile.obj