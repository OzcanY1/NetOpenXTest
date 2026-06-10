object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 326
  ClientWidth = 831
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnDestroy = FormDestroy
  TextHeight = 15
  object Label1: TLabel
    Left = 72
    Top = 35
    Width = 29
    Height = 15
    Caption = 'Sirket'
  end
  object Label2: TLabel
    Left = 72
    Top = 64
    Width = 45
    Height = 15
    Caption = 'Kullan'#305'c'#305
  end
  object Label3: TLabel
    Left = 72
    Top = 93
    Width = 23
    Height = 15
    Caption = 'Sifre'
  end
  object LabelSirket: TLabel
    Left = 144
    Top = 11
    Width = 29
    Height = 15
    Caption = 'Sirket'
  end
  object Label4: TLabel
    Left = 408
    Top = 12
    Width = 60
    Height = 15
    Caption = 'PATHKODU'
  end
  object Label5: TLabel
    Left = 408
    Top = 36
    Width = 92
    Height = 15
    Caption = 'ONAYNUMARASI'
  end
  object Label6: TLabel
    Left = 408
    Top = 84
    Width = 62
    Height = 15
    Caption = 'ProgramNo'
  end
  object Label7: TLabel
    Left = 408
    Top = 60
    Width = 51
    Height = 15
    Caption = 'ModulNo'
  end
  object Label8: TLabel
    Left = 408
    Top = 181
    Width = 75
    Height = 15
    Caption = 'ILKACIKLAMA'
  end
  object Label9: TLabel
    Left = 408
    Top = 157
    Width = 76
    Height = 15
    Caption = 'KULLANICINO'
  end
  object Label10: TLabel
    Left = 408
    Top = 133
    Width = 49
    Height = 15
    Caption = 'Aciklama'
  end
  object Label11: TLabel
    Left = 408
    Top = 108
    Width = 51
    Height = 15
    Caption = 'IncKeyNo'
  end
  object Label12: TLabel
    Left = 408
    Top = 230
    Width = 98
    Height = 15
    Caption = 'KAPKULLANICINO'
  end
  object Label13: TLabel
    Left = 408
    Top = 205
    Width = 74
    Height = 15
    Caption = 'WFONTABLES'
  end
  object Durum: TLabel
    Left = 408
    Top = 264
    Width = 345
    Height = 15
    Caption = 'Durum'
  end
  object edtSirket: TEdit
    Left = 144
    Top = 32
    Width = 121
    Height = 23
    TabOrder = 0
    Text = 'RODA2012'
  end
  object edtUser: TEdit
    Left = 144
    Top = 61
    Width = 121
    Height = 23
    TabOrder = 1
    Text = 'netsis'
  end
  object edtPass: TEdit
    Left = 144
    Top = 90
    Width = 121
    Height = 23
    TabOrder = 2
    Text = '1'
  end
  object btnbaglan: TButton
    Left = 152
    Top = 136
    Width = 75
    Height = 25
    Caption = 'btnbaglan'
    TabOrder = 3
    OnClick = btnbaglanClick
  end
  object btnOnay: TButton
    Left = 233
    Top = 136
    Width = 75
    Height = 25
    Caption = 'btnOnay'
    TabOrder = 4
    OnClick = btnOnayClick
  end
  object PATHKODU: TEdit
    Left = 520
    Top = 8
    Width = 200
    Height = 23
    TabOrder = 5
    Text = 'Siparis1'
  end
  object ONAYNUMARASI: TEdit
    Left = 520
    Top = 32
    Width = 200
    Height = 23
    TabOrder = 6
  end
  object ModulNo: TEdit
    Left = 520
    Top = 56
    Width = 200
    Height = 23
    TabOrder = 7
    Text = '1'
  end
  object ProgramNo: TEdit
    Left = 520
    Top = 80
    Width = 200
    Height = 23
    TabOrder = 8
    Text = '8'
  end
  object IncKeyNo: TEdit
    Left = 520
    Top = 104
    Width = 200
    Height = 23
    TabOrder = 9
  end
  object Aciklama: TEdit
    Left = 520
    Top = 129
    Width = 200
    Height = 23
    TabOrder = 10
  end
  object KULLANICINO: TEdit
    Left = 520
    Top = 153
    Width = 200
    Height = 23
    TabOrder = 11
    Text = '1'
  end
  object ILKACIKLAMA: TEdit
    Left = 520
    Top = 177
    Width = 200
    Height = 23
    TabOrder = 12
  end
  object WFONTABLES: TEdit
    Left = 520
    Top = 201
    Width = 200
    Height = 23
    TabOrder = 13
    Text = 'TblSipamas,TblSipatra,TblSSatirAc'
  end
  object KAPKULLANICINO: TEdit
    Left = 520
    Top = 226
    Width = 200
    Height = 23
    TabOrder = 14
    Text = '1'
  end
end
