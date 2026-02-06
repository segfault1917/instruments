; IScriptText  Interface
;--------------------------------------------------------------------------
;

sIID_IScriptText   TEXTEQU <{017275E83H, 0E4FAH, 011d1H, \
                            {0A3H, 024H, 044H, 045H, 053H, 054H, 000H, 000H}}>

sLIBID_ScriptText  TEXTEQU <{017275E83H, 0E4FAH, 011d2H, \
                            {0A3H, 024H, 044H, 045H, 053H, 054H, 000H, 000H}}>

sCLSID_ScriptText  TEXTEQU <{017275E83H, 0E4FAH, 011d3H, \
                            {0A3H, 024H, 044H, 045H, 053H, 054H, 000H, 000H}}>


_vtIScriptText MACRO CastName:REQ
    ; IDispatch methods 
    _vtIDispatch CastName
    ; IScriptText methods
    &CastName&_SetText         comethod2 ?
ENDM

IScriptText              STRUCT
    _vtIScriptText IScriptText
IScriptText              ENDS


