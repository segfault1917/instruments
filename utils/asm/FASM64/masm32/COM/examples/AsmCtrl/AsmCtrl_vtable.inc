; AsmCtrl_vtable.inc
;
;  lots of definitions, let's dump them here.
;

.data

;IAsmCtrl            vtable definition
_vtable     STRUCT      
IAsmCtrl                    DWORD   QueryInterface
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   GetTypeInfoCount
                            DWORD   GetTypeInfo
                            DWORD   GetIDsOfNames
                            DWORD   Invoke_
                            DWORD   put_Value
                            DWORD   get_Value
                            DWORD   Raise
                            DWORD   put_ForeColor
                            DWORD   get_ForeColor
                            DWORD   put_BackColor
                            DWORD   get_BackColor
                            DWORD   AboutBox 
IOleObject                  DWORD   QueryInterface
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   IOleObject_SetClientSite
                            DWORD   IOleObject_GetClientSite
                            DWORD   IOleObject_SetHostNames
                            DWORD   IOleObject_Close
                            DWORD   IOleObject_SetMoniker
                            DWORD   IOleObject_GetMoniker
                            DWORD   IOleObject_InitFromData
                            DWORD   IOleObject_GetClipboardData
                            DWORD   IOleObject_DoVerb
                            DWORD   IOleObject_EnumVerbs
                            DWORD   IOleObject_Update
                            DWORD   IOleObject_IsUpToDate
                            DWORD   IOleObject_GetUserClassID
                            DWORD   IOleObject_GetUserType
                            DWORD   IOleObject_SetExtent
                            DWORD   IOleObject_GetExtent
                            DWORD   IOleObject_Advise
                            DWORD   IOleObject_Unadvise
                            DWORD   IOleObject_EnumAdvise
                            DWORD   IOleObject_GetMiscStatus
                            DWORD   IOleObject_SetColorScheme
IProvideClassInfo           DWORD   QueryInterface
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   IProvideClassInfo_GetClassInfo    
IPersist                    DWORD   QueryInterface                       
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   IPersist_GetClassID
IPersistStreamInit          DWORD   QueryInterface                       
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   IPersist_GetClassID
                            DWORD   IPersistStreamInit_IsDirty
                            DWORD   IPersistStreamInit_Load
                            DWORD   IPersistStreamInit_Save
                            DWORD   IPersistStreamInit_GetSizeMax
                            DWORD   IPersistStreamInit_InitNew

IPersistPropertyBag         DWORD   QueryInterface                       
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   IPersist_GetClassID
                            DWORD   IPersistPropertyBag_InitNew
                            DWORD   IPersistPropertyBag_Load
                            DWORD   IPersistPropertyBag_Save

IViewObject                 DWORD   QueryInterface
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   IViewObject_Draw
                            DWORD   IViewObject_GetColorSet	
                            DWORD   IViewObject_Freeze
                            DWORD   IViewObject_Unfreeze
                            DWORD   IViewObject_SetAdvise
                            DWORD   IViewObject_GetAdvise		
IViewObject2                DWORD   IViewObject2_GetExtent
ISpecifyPropertyPages       DWORD   QueryInterface
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   ISpecifyPropertyPages_GetPages
ICategorizeProperties       DWORD   QueryInterface
                            DWORD   AddRef
                            DWORD   Release
                            DWORD   ICategorizeProperties_MapPropertyToCategory 
                            DWORD   ICategorizeProperties_GetCategoryName 
_vtable     ENDS

; end of vtable
