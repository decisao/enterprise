inherited formClassTrib: TformClassTrib
  Caption = 'Classifica'#231#227'o Tribut'#225'ria IBS/CBS (cClassTrib)'
  ClientHeight = 520
  ClientWidth = 780
  OnCreate = FormCreate
  ExplicitWidth = 788
  ExplicitHeight = 554
  PixelsPerInch = 96
  TextHeight = 13
  inherited pgcDados: TcxPageControl
    Width = 780
    Height = 497
    ExplicitWidth = 780
    ExplicitHeight = 497
    ClientRectBottom = 496
    ClientRectRight = 779
    inherited tabVisual: TcxTabSheet
      ExplicitWidth = 778
      ExplicitHeight = 495
      inherited dxBarDockControl_BotoesSelecao: TdxBarDockControl
        Width = 778
        ExplicitWidth = 778
      end
      inherited dxBarDockControl_Selecao: TdxBarDockControl
        Width = 778
        ExplicitWidth = 778
      end
      inherited pnlFundoGrade: TPanel
        Width = 778
        Height = 420
        ExplicitWidth = 778
        ExplicitHeight = 420
        inherited dxBarDockControl_Links: TdxBarDockControl
          Width = 778
          ExplicitWidth = 778
        end
        inherited dxBarDockControlWhere: TdxBarDockControl
          Width = 778
          ExplicitWidth = 778
        end
        object pnlImportar: TPanel
          Left = 0
          Top = 0
          Width = 778
          Height = 36
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          object lblFonteSVRS: TLabel
            Left = 248
            Top = 11
            Width = 398
            Height = 13
            Caption = 
              'Fonte oficial: dfe-portal.svrs.rs.gov.br/CFF/ClassificacaoTribu' +
              'taria'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGrayText
            Font.Height = -11
            Font.Name = 'Verdana'
            Font.Style = []
            ParentFont = False
          end
          object btnImportarSVRS: TcxButton
            Left = 8
            Top = 5
            Width = 228
            Height = 25
            Caption = 'Importar Tabela SVRS (CSV / JSON)...'
            TabOrder = 0
            OnClick = btnImportarSVRSClick
          end
        end
        inherited grdDados: TcxGrid
          Top = 36
          Width = 778
          Height = 330
          ExplicitTop = 36
          ExplicitWidth = 778
          ExplicitHeight = 330
          inherited cxGrid1DBTableView1: TcxGridDBTableView
            object cxGrid1DBTableView1SEL: TcxGridDBColumn
              DataBinding.FieldName = 'SEL'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Width = 30
            end
            object cxGrid1DBTableView1CCLASSTRIB: TcxGridDBColumn
              Caption = 'cClassTrib'
              DataBinding.FieldName = 'CCLASSTRIB'
              SortIndex = 0
              SortOrder = soAscending
              Width = 85
            end
            object cxGrid1DBTableView1CST: TcxGridDBColumn
              Caption = 'CST'
              DataBinding.FieldName = 'CST'
              Width = 50
            end
            object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
              Caption = 'Descri'#231#227'o'
              DataBinding.FieldName = 'DESCRICAO'
              Width = 340
            end
            object cxGrid1DBTableView1RED_IBS: TcxGridDBColumn
              Caption = 'Red. IBS (%)'
              DataBinding.FieldName = 'RED_IBS'
              Width = 80
            end
            object cxGrid1DBTableView1RED_CBS: TcxGridDBColumn
              Caption = 'Red. CBS (%)'
              DataBinding.FieldName = 'RED_CBS'
              Width = 80
            end
            object cxGrid1DBTableView1IND_GIBSCBS: TcxGridDBColumn
              Caption = 'gIBSCBS'
              DataBinding.FieldName = 'IND_GIBSCBS'
              Width = 55
            end
            object cxGrid1DBTableView1ATIVO: TcxGridDBColumn
              Caption = 'Ativo'
              DataBinding.FieldName = 'ATIVO'
              Width = 45
            end
          end
        end
      end
    end
    inherited tabDetalhe: TcxTabSheet
      ExplicitWidth = 778
      ExplicitHeight = 495
      inherited dbnDetalhes: TDBNavigator
        Hints.Strings = ()
      end
      inherited dxBarDockControl_BotesDetalhes: TdxBarDockControl
        Width = 778
        ExplicitWidth = 778
      end
      inherited pnlEdicao: TPanel
        Width = 778
        Height = 445
        ExplicitWidth = 778
        ExplicitHeight = 445
        object Label1: TLabel
          Left = 16
          Top = 16
          Width = 98
          Height = 13
          Caption = 'cClassTrib (6 dig.)'
          FocusControl = dedCCLASSTRIB
        end
        object Label2: TLabel
          Left = 144
          Top = 16
          Width = 82
          Height = 13
          Caption = 'CST IBS/CBS'
          FocusControl = dedCST
        end
        object Label3: TLabel
          Left = 16
          Top = 64
          Width = 55
          Height = 13
          Caption = 'Descri'#231#227'o'
          FocusControl = dedDESCRICAO
        end
        object Label4: TLabel
          Left = 16
          Top = 112
          Width = 93
          Height = 13
          Caption = 'Redu'#231#227'o IBS (%)'
          FocusControl = dedRED_IBS
        end
        object Label5: TLabel
          Left = 144
          Top = 112
          Width = 97
          Height = 13
          Caption = 'Redu'#231#227'o CBS (%)'
          FocusControl = dedRED_CBS
        end
        object Label6: TLabel
          Left = 272
          Top = 112
          Width = 109
          Height = 13
          Caption = 'Tipo RBSN (Simples)'
          FocusControl = dedTP_RBSN
        end
        object dedCCLASSTRIB: TcxDBTextEdit
          Tag = 1
          Left = 16
          Top = 32
          DataBinding.DataField = 'CCLASSTRIB'
          DataBinding.DataSource = dsrDados
          Properties.MaxLength = 6
          TabOrder = 0
          Width = 113
        end
        object dedCST: TcxDBTextEdit
          Left = 144
          Top = 32
          DataBinding.DataField = 'CST'
          DataBinding.DataSource = dsrDados
          Properties.MaxLength = 3
          TabOrder = 1
          Width = 97
        end
        object dedDESCRICAO: TcxDBTextEdit
          Left = 16
          Top = 80
          DataBinding.DataField = 'DESCRICAO'
          DataBinding.DataSource = dsrDados
          Properties.MaxLength = 254
          TabOrder = 2
          Width = 680
        end
        object dedRED_IBS: TcxDBTextEdit
          Left = 16
          Top = 128
          DataBinding.DataField = 'RED_IBS'
          DataBinding.DataSource = dsrDados
          TabOrder = 3
          Width = 113
        end
        object dedRED_CBS: TcxDBTextEdit
          Left = 144
          Top = 128
          DataBinding.DataField = 'RED_CBS'
          DataBinding.DataSource = dsrDados
          TabOrder = 4
          Width = 113
        end
        object dedTP_RBSN: TcxDBTextEdit
          Left = 272
          Top = 128
          DataBinding.DataField = 'TP_RBSN'
          DataBinding.DataSource = dsrDados
          Properties.MaxLength = 20
          TabOrder = 5
          Width = 177
        end
        object chkIND_GIBSCBS: TcxDBCheckBox
          Left = 16
          Top = 168
          Caption = 'Exige grupo de c'#225'lculo IBS/CBS (ind_gIBSCBS)'
          DataBinding.DataField = 'IND_GIBSCBS'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 6
          Width = 300
        end
        object chkIND_GRED: TcxDBCheckBox
          Left = 16
          Top = 194
          Caption = 'Aplica redu'#231#227'o de al'#237'quota (ind_gRed)'
          DataBinding.DataField = 'IND_GRED'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 7
          Width = 300
        end
        object chkIND_GDIF: TcxDBCheckBox
          Left = 16
          Top = 220
          Caption = 'Permite diferimento (ind_gDif)'
          DataBinding.DataField = 'IND_GDIF'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 8
          Width = 300
        end
        object chkIND_GTRIBREGULAR: TcxDBCheckBox
          Left = 16
          Top = 246
          Caption = 'Tributa'#231#227'o regular (ind_gTribRegular)'
          DataBinding.DataField = 'IND_GTRIBREGULAR'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 9
          Width = 300
        end
        object chkIND_GCREDPRES: TcxDBCheckBox
          Left = 344
          Top = 168
          Caption = 'Cr'#233'dito presumido (ind_gCredPres)'
          DataBinding.DataField = 'IND_GCREDPRES'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 10
          Width = 280
        end
        object chkIND_MONO: TcxDBCheckBox
          Left = 344
          Top = 194
          Caption = 'Tributa'#231#227'o monof'#225'sica (ind_Mono)'
          DataBinding.DataField = 'IND_MONO'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 11
          Width = 280
        end
        object chkIND_NFE: TcxDBCheckBox
          Left = 344
          Top = 220
          Caption = 'V'#225'lido para NF-e modelo 55 (ind_NFe)'
          DataBinding.DataField = 'IND_NFE'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 12
          Width = 280
        end
        object chkATIVO: TcxDBCheckBox
          Left = 344
          Top = 246
          Caption = 'Registro ativo'
          DataBinding.DataField = 'ATIVO'
          DataBinding.DataSource = dsrDados
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 13
          Width = 180
        end
      end
    end
  end
  inherited dxStatusBar: TdxStatusBar
    Top = 497
    Width = 780
    ExplicitTop = 497
    ExplicitWidth = 780
  end
  inherited dxBarManagerCad: TdxBarManager
    DockControlHeights = (
      0
      0
      0
      0)
    inherited btnAdicionar: TdxBarLargeButton
      ImageIndex = 96
    end
    inherited cmbSelecionar: TdxBarCombo
      Tag = 1
    end
  end
  inherited cdsDados: TClientDataSet
    CommandText = 'SELECT '#39'N'#39' AS SEL, CT.* FROM CLASSTRIB CT'
    ProviderName = 'pvClassTrib'
    OnNewRecord = cdsDadosNewRecord
    object cdsDadosSEL: TStringField
      DisplayLabel = '**'
      FieldName = 'SEL'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object cdsDadosCCLASSTRIB: TStringField
      DisplayLabel = 'cClassTrib'
      FieldName = 'CCLASSTRIB'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 6
    end
    object cdsDadosCST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'CST'
      Required = True
      FixedChar = True
      Size = 3
    end
    object cdsDadosDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Required = True
      Size = 254
    end
    object cdsDadosRED_IBS: TFloatField
      DisplayLabel = 'Red. IBS (%)'
      FieldName = 'RED_IBS'
      DisplayFormat = '#,##0.00'
    end
    object cdsDadosRED_CBS: TFloatField
      DisplayLabel = 'Red. CBS (%)'
      FieldName = 'RED_CBS'
      DisplayFormat = '#,##0.00'
    end
    object cdsDadosIND_GIBSCBS: TStringField
      DisplayLabel = 'gIBSCBS'
      FieldName = 'IND_GIBSCBS'
      FixedChar = True
      Size = 1
    end
    object cdsDadosIND_GRED: TStringField
      DisplayLabel = 'Red.'
      FieldName = 'IND_GRED'
      FixedChar = True
      Size = 1
    end
    object cdsDadosIND_GDIF: TStringField
      DisplayLabel = 'Dif.'
      FieldName = 'IND_GDIF'
      FixedChar = True
      Size = 1
    end
    object cdsDadosIND_GTRIBREGULAR: TStringField
      DisplayLabel = 'Trib. Reg.'
      FieldName = 'IND_GTRIBREGULAR'
      FixedChar = True
      Size = 1
    end
    object cdsDadosIND_GCREDPRES: TStringField
      DisplayLabel = 'Cr'#233'd. Pres.'
      FieldName = 'IND_GCREDPRES'
      FixedChar = True
      Size = 1
    end
    object cdsDadosIND_MONO: TStringField
      DisplayLabel = 'Mono'
      FieldName = 'IND_MONO'
      FixedChar = True
      Size = 1
    end
    object cdsDadosIND_NFE: TStringField
      DisplayLabel = 'NF-e'
      FieldName = 'IND_NFE'
      FixedChar = True
      Size = 1
    end
    object cdsDadosTP_RBSN: TStringField
      DisplayLabel = 'Tipo RBSN'
      FieldName = 'TP_RBSN'
      FixedChar = True
      Size = 20
    end
    object cdsDadosDINI_VIG: TDateField
      DisplayLabel = 'In'#237'cio Vig.'
      FieldName = 'DINI_VIG'
    end
    object cdsDadosDFIM_VIG: TDateField
      DisplayLabel = 'Fim Vig.'
      FieldName = 'DFIM_VIG'
    end
    object cdsDadosATIVO: TStringField
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 40290.741800729160000000
      BuiltInReportLink = True
    end
  end
  object dlgImportar: TOpenDialog
    DefaultExt = 'csv'
    Filter = 
      'Arquivos CSV ou JSON (*.csv;*.json)|*.csv;*.json|Todos os arquiv' +
      'os (*.*)|*.*'
    Title = 'Selecionar tabela oficial ClassTrib (SVRS)'
    Left = 560
    Top = 8
  end
end
