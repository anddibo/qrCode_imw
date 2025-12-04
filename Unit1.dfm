object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object img1: TImage
    Left = 160
    Top = 80
    Width = 217
    Height = 201
    Stretch = True
  end
  object btnGerar: TButton
    Left = 160
    Top = 49
    Width = 75
    Height = 25
    Caption = 'Gerar'
    TabOrder = 0
    OnClick = btnGerarClick
  end
  object btnSalvar: TButton
    Left = 241
    Top = 49
    Width = 75
    Height = 25
    Caption = 'Salvar'
    TabOrder = 1
    OnClick = btnSalvarClick
  end
end
