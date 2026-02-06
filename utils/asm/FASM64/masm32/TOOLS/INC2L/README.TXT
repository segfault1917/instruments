inc2l.exe

This utility is used to create Microsoft compatible IMPORT libraries from
MASM assembler format include files.

The prototypes must be in the normal MASM form,

===============================================
FunctionName PROTO :DWORD,:DWORD,:DWORD,:DWORD
===============================================

To use this utility, you MUST have ML.EXE and LINK.EXE in the BIN directory
of MASM32 as the current paths are hard coded into the EXE file. Relative
paths are used so this utility MUST be used on the same drive as the MASM32
directory.

Create your include file making sure that the syntax is correct and all of
function names are correct and then run this utility to create the IMPORT
library.

inc2l yourfile.inc

The result will be,

yourfile.lib

This allows you to create IMPORT libraries for DLLs that are not written in
a Microsoft language where you need a library to use the DLL in MASM or VC.

It has been tested on the INCLUDE files that are part of MASM32 and the
libraries work correctly with MASM.

The utility does not support wildcard file names while it is in its
development stage. If you need to create multiple libraries with this
version, you will need to use the command line FOR/IN/DO that is supported
in DOS based versions of Windows. It has not been tested with CMD.EXE from
winNT/2K/XP.

Regards,

hutch@movsd.com