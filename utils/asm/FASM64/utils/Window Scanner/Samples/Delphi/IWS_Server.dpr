program IWS_Server;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  s0m_WS_IPC in 's0m_WS_IPC.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
