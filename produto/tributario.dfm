object formTributario: TformTributario
  Left = 327
  Top = 281
  BorderStyle = bsDialog
  Caption = 'Tribut'#225'rio'
  ClientHeight = 315
  ClientWidth = 310
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 310
    Height = 315
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 0
    object Bevel1: TBevel
      Left = 0
      Top = 272
      Width = 310
      Height = 2
      Align = alBottom
      Shape = bsBottomLine
      ExplicitTop = 123
      ExplicitWidth = 309
    end
    object pnlDados: TPanel
      Left = 0
      Top = 0
      Width = 310
      Height = 272
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object chkAtualizarICMS: TcxCheckBox
        Left = 20
        Top = 8
        Caption = 'Atualizar ICMS / Sit. Tribut'#225'ria'
        State = cbsChecked
        TabOrder = 2
        Width = 240
      end
      object Label1: TLabel
        Left = 24
        Top = 34
        Width = 108
        Height = 13
        Caption = 'Situa'#231#227'o Tribut'#225'ria'
      end
      object Label2: TLabel
        Left = 152
        Top = 34
        Width = 97
        Height = 13
        Caption = 'ICMS Venda (%)'
        FocusControl = edtICMS
      end
      object edtICMS: TcxCurrencyEdit
        Left = 151
        Top = 50
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        TabOrder = 1
        OnEnter = edtSenhaEnter
        OnExit = edtSenhaExit
        Width = 121
      end
      object edtSitTribu: TcxComboBox
        Left = 23
        Top = 50
        Properties.Items.Strings = (
          '000'
          '010'
          '020'
          '030'
          '040'
          '041'
          '050'
          '051'
          '060'
          '070'
          '090'
          '100'
          '110'
          '120'
          '130'
          '140'
          '141'
          '150'
          '151'
          '160'
          '170'
          '190'
          '200'
          '210'
          '220'
          '230'
          '240'
          '241'
          '250'
          '251'
          '260'
          '270'
          '290')
        TabOrder = 0
        Width = 98
      end
      object chkAtualizarReforma: TcxCheckBox
        Left = 20
        Top = 94
        Caption = 'Atualizar Reforma Tribut'#225'ria (IBS/CBS)'
        TabOrder = 3
        Width = 260
      end
      object lbCSTIBSCBS: TLabel
        Left = 24
        Top = 122
        Width = 76
        Height = 13
        Caption = 'CST IBS/CBS'
        FocusControl = edtCSTIBSCBS
      end
      object lbClassTrib: TLabel
        Left = 152
        Top = 122
        Width = 60
        Height = 13
        Cursor = crHandPoint
        Caption = 'cClassTrib'
        FocusControl = edtClassTrib
        Font.Charset = ANSI_CHARSET
        Font.Color = clMaroon
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = lbClassTribClick
      end
      object lbCAtivSN: TLabel
        Left = 24
        Top = 176
        Width = 148
        Height = 13
        Caption = 'Ativ. SN (01/02/03/04/90)'
        FocusControl = edtCAtivSN
      end
      object edtCSTIBSCBS: TcxTextEdit
        Left = 23
        Top = 138
        Properties.MaxLength = 3
        TabOrder = 4
        Text = '000'
        OnEnter = edtSenhaEnter
        OnExit = edtSenhaExit
        Width = 98
      end
      object edtClassTrib: TcxTextEdit
        Left = 151
        Top = 138
        Properties.MaxLength = 6
        TabOrder = 5
        Text = '000001'
        OnEnter = edtSenhaEnter
        OnExit = edtSenhaExit
        Width = 121
      end
      object edtCAtivSN: TcxComboBox
        Left = 23
        Top = 192
        Properties.Items.Strings = (
          '01'
          '02'
          '03'
          '04'
          '90')
        TabOrder = 6
        Text = '01'
        Width = 98
      end
    end
    object pnlBotoes: TPanel
      Left = 0
      Top = 274
      Width = 310
      Height = 41
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object cxButton1: TcxButton
        Left = 23
        Top = 6
        Width = 91
        Height = 25
        Cursor = crHandPoint
        Caption = 'OK'
        TabOrder = 0
        OnClick = cxButton1Click
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.NativeStyle = False
      end
      object cxButton2: TcxButton
        Left = 127
        Top = 6
        Width = 91
        Height = 25
        Cursor = crHandPoint
        Cancel = True
        Caption = 'Cancelar'
        TabOrder = 1
        OnClick = cxButton2Click
        LookAndFeel.Kind = lfOffice11
      end
    end
  end
  object cdsTributario: TClientDataSet
    Aggregates = <>
    FetchOnDemand = False
    Params = <
      item
        DataType = ftInteger
        Precision = 4
        Name = 'CODPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftFixedChar
        Precision = 3
        Name = 'SITTRIBUTARIA'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Precision = 9
        NumericScale = 4
        Name = 'ICMSVENDA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Precision = 4
        Name = 'CODEMPRESA'
        ParamType = ptInput
      end>
    ProviderName = 'pmTributario'
    RemoteServer = formPrincipal.SocketConnection
    Left = 176
    Top = 64
  end
  object dsrTributario: TDataSource
    AutoEdit = False
    DataSet = cdsTributario
    Left = 176
    Top = 112
  end
  object dxMemProdutos: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 176
    Top = 16
    object dxMemProdutosCODPRODUTO: TIntegerField
      FieldName = 'CODPRODUTO'
    end
  end
  object cdsTributarioReforma: TClientDataSet
    Aggregates = <>
    FetchOnDemand = False
    Params = <
      item
        DataType = ftInteger
        Precision = 4
        Name = 'CODPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftFixedChar
        Precision = 3
        Name = 'CST_IBSCBS'
        ParamType = ptInput
      end
      item
        DataType = ftFixedChar
        Precision = 6
        Name = 'CCLASSTRIB'
        ParamType = ptInput
      end
      item
        DataType = ftFixedChar
        Precision = 2
        Name = 'CATIVSN'
        ParamType = ptInput
      end>
    ProviderName = 'pmTributarioReforma'
    RemoteServer = formPrincipal.SocketConnection
    Left = 240
    Top = 64
  end
end
