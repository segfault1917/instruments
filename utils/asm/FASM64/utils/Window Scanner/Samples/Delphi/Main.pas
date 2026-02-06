unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, s0m_WS_IPC;

type
  TForm1 = class(TMsgHandledForm)
  // You must change TForm to TMsgHandled form, if you want to communicate with InqSoft Window Scanner
    Button1: TButton;
    Label1: TLabel;
    Edit1: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  ReceivedHandle:HWND=0;


implementation

{$R *.dfm}

procedure HandleReceived(IWS_data:integer);
// This is handler of received data. Look at TDataReceived type in s0m_WS_IPC unit
begin
 ReceivedHandle:=IWS_data;
 Form1.Edit1.Text:=IntToHex(IWS_data,8);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
 FDataReceived:=HandleReceived; // Now we install handler of received data
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
 if ReceivedHandle<>0 then
  begin
   SendMessage(ReceivedHandle,WM_CLOSE,0,0);
   ReceivedHandle:=0;
  end;
end;

end.
