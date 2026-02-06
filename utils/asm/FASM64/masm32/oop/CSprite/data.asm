MAX_SMILIES		equ		30

.data?
SmileyArray		dd		MAX_SMILIES dup (?)      ;Finite array size when compilied
                                                       ; As an alternate, one could use
                                                       ; the Linked List object instead
                                                       ; to create a dynamic array that
                                                       ; can grow at run time, but for 
                                                       ; simplicity this will surfice for
                                                       ; the graphical object example.