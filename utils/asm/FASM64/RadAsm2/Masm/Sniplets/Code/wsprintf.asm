.data
    numbers dd 50
    message db "Total is %u",0


.data?

    buffer  db 10 dup(?)


.code

start:


    invoke  wsprintf,ADDR buffer,ADDR message,numbers
    invoke  MessageBox,0,addr buffer,addr buffer,0
    invoke  ExitProcess,0        

end  start

end