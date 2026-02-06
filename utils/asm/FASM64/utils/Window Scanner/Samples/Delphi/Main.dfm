object Form1: TForm1
  Left = 389
  Top = 231
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'InqSoft Window Scanner - Simple server'
  ClientHeight = 61
  ClientWidth = 250
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 4
    Top = 8
    Width = 116
    Height = 13
    Caption = 'Selected window handle'
  end
  object Button1: TButton
    Left = 4
    Top = 32
    Width = 241
    Height = 25
    Caption = 'Close selected window'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 124
    Top = 4
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 1
  end
end
