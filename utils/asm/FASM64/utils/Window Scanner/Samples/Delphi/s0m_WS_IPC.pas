unit s0m_WS_IPC;

interface

uses Windows,Messages,Forms,SysUtils,Classes;

type TFDataReceived=procedure (data:integer);
     TFStateChanged=procedure (new_state:integer);

type TMsgHandledForm=class(TForm)
      private
      public
       FDataReceived:TFDataReceived;
       FStateChanged:TFStateChanged;
       procedure AfterConstruction; override;

       procedure Dispatch(var Message);override;
       function Receive_IPC_Data(var Data:integer):boolean;
     end;



const IWS_IPC_MESSAGE='InqSoft Window Scanner IPC Message';
      IWS_=$4957535F; // Флаг "IWS передает хэндл"
      IWS_SEND_STATE=$4957535E; // Флаг "IWS передает данные о собственном состоянии"

var Message_For_IPC:cardinal=0;
    Received_Handle:integer=0;DataReceived:boolean=false;

function tlSendMessage(h:HWND; msg:cardinal; wParam,lParam:integer; var res:cardinal):boolean;
procedure Send_IPC_Data(wnd:HWND;data:integer);
procedure Broadcast_IPC_Data(data:integer);
procedure Broadcast_IPC_State(state:integer);

implementation

function tlSendMessage(h:HWND; msg:cardinal; wParam,lParam:integer; var res:cardinal):boolean;
begin
 result:=(SendMessageTimeout(h,msg,wParam,lParam,SMTO_BLOCK,500,res)<>0);
end;

procedure TMsgHandledForm.AfterConstruction;
begin
  FDataReceived:=nil;
  FStateChanged:=nil;
  inherited;
end;

procedure TMsgHandledForm.Dispatch(var Message);
var msg_ID:cardinal;
    _wParam,_lParam:integer;
begin
 with TMessage(Message) do
 begin
  msg_ID:=msg;
  _wParam:=WParam;
  _lParam:=LParam;
 end;
 if (Message_For_IPC<>0) and (msg_ID=Message_For_IPC)
  then
   begin
    if _wParam=IWS_ then
     begin
      // Получен хэндл окна от InqSoft Window Scanner
      DataReceived:=true;
      Received_Handle:=_lParam;
      if Assigned(FDataReceived) then FDataReceived(_lParam);
     end;
    if _wParam=IWS_SEND_STATE then
     begin
      // Получено сообщение об изменении состояния окна от InqSoft Window Scanner
      if Assigned(FStateChanged) then FStateChanged(_lParam);
     end;
   end
  else inherited;

end;

function TMsgHandledForm.Receive_IPC_Data(var Data: integer): boolean;
begin
 result:=DataReceived;
 if result then Data:=Received_Handle else Data:=0;
 DataReceived:=false;
end;

procedure Send_IPC_Data(wnd:HWND;data:integer);
var res:cardinal;
begin
 tlSendMessage(wnd,Message_For_IPC,IWS_,data,res);
end;

procedure Broadcast_IPC_Data(data:integer);
begin
 SendNotifyMessage(HWND_BROADCAST,Message_For_IPC,IWS_,data);
end;

procedure Broadcast_IPC_State(state:integer);
begin
 SendNotifyMessage(HWND_BROADCAST,Message_For_IPC,IWS_SEND_STATE,state);
end;

initialization
begin
 Message_For_IPC:=RegisterWindowMessage(IWS_IPC_MESSAGE);
end;

end.
