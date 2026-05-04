object Form3: TForm3
  Left = 0
  Top = 0
  Caption = 'Brinde F'#225'cil - Gest'#227'o de Brindes para Funcion'#225'rios'
  ClientHeight = 690
  ClientWidth = 1100
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 1100
    Height = 72
    Align = alTop
    BevelOuter = bvNone
    Color = 15395562
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1096
    object lblTitulo: TLabel
      Left = 16
      Top = 12
      Width = 438
      Height = 25
      Caption = 'Cadastro de Tamanhos para Distribui'#231#227'o de Brindes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -19
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
  end
  object gbCadastro: TGroupBox
    Left = 12
    Top = 84
    Width = 1076
    Height = 132
    Caption = ' Dados do Funcion'#225'rio '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object lblCpf: TLabel
      Left = 16
      Top = 30
      Width = 20
      Height = 15
      Caption = 'CPF'
    end
    object lblNome: TLabel
      Left = 178
      Top = 30
      Width = 33
      Height = 15
      Caption = 'Nome'
    end
    object lblEmail: TLabel
      Left = 490
      Top = 30
      Width = 34
      Height = 15
      Caption = 'E-mail'
    end
    object lblCamiseta: TLabel
      Left = 782
      Top = 30
      Width = 77
      Height = 15
      Caption = 'Tam. Camiseta'
    end
    object lblCalcado: TLabel
      Left = 909
      Top = 30
      Width = 71
      Height = 15
      Caption = 'Tam. Cal'#231'ado'
    end
    object edtCpf: TEdit
      Left = 16
      Top = 50
      Width = 150
      Height = 23
      TabOrder = 0
    end
    object edtNome: TEdit
      Left = 178
      Top = 50
      Width = 300
      Height = 23
      TabOrder = 1
    end
    object edtEmail: TEdit
      Left = 490
      Top = 50
      Width = 280
      Height = 23
      TabOrder = 2
    end
    object cbCamiseta: TComboBox
      Left = 782
      Top = 50
      Width = 115
      Height = 23
      Style = csDropDownList
      TabOrder = 3
    end
    object spCalcado: TSpinEdit
      Left = 909
      Top = 50
      Width = 92
      Height = 24
      MaxValue = 48
      MinValue = 34
      TabOrder = 4
      Value = 34
    end
    object btnNovo: TButton
      Left = 16
      Top = 88
      Width = 100
      Height = 28
      Caption = 'Novo'
      TabOrder = 5
      OnClick = btnNovoClick
    end
    object btnSalvar: TButton
      Left = 124
      Top = 88
      Width = 100
      Height = 28
      Caption = 'Salvar'
      Default = True
      TabOrder = 6
      OnClick = btnSalvarClick
    end
    object btnExcluir: TButton
      Left = 232
      Top = 88
      Width = 100
      Height = 28
      Caption = 'Excluir'
      TabOrder = 7
      OnClick = btnExcluirClick
    end
  end
  object gbFiltros: TGroupBox
    Left = 12
    Top = 224
    Width = 1076
    Height = 108
    Caption = ' Filtros de Pesquisa '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object lblBuscaCpf: TLabel
      Left = 16
      Top = 28
      Width = 20
      Height = 15
      Caption = 'CPF'
    end
    object lblBuscaNome: TLabel
      Left = 178
      Top = 28
      Width = 33
      Height = 15
      Caption = 'Nome'
    end
    object lblBuscaEmail: TLabel
      Left = 440
      Top = 28
      Width = 34
      Height = 15
      Caption = 'E-mail'
    end
    object lblBuscaCamiseta: TLabel
      Left = 672
      Top = 28
      Width = 77
      Height = 15
      Caption = 'Tam. Camiseta'
    end
    object lblBuscaCalcado: TLabel
      Left = 794
      Top = 28
      Width = 71
      Height = 15
      Caption = 'Tam. Cal'#231'ado'
    end
    object edtBuscaCpf: TEdit
      Left = 16
      Top = 48
      Width = 150
      Height = 23
      TabOrder = 0
    end
    object edtBuscaNome: TEdit
      Left = 178
      Top = 48
      Width = 250
      Height = 23
      TabOrder = 1
    end
    object edtBuscaEmail: TEdit
      Left = 440
      Top = 48
      Width = 220
      Height = 23
      TabOrder = 2
    end
    object cbBuscaCamiseta: TComboBox
      Left = 672
      Top = 48
      Width = 110
      Height = 23
      Style = csDropDownList
      TabOrder = 3
    end
    object edtBuscaCalcado: TEdit
      Left = 794
      Top = 48
      Width = 90
      Height = 23
      NumbersOnly = True
      TabOrder = 4
    end
    object btnPesquisar: TButton
      Left = 896
      Top = 46
      Width = 85
      Height = 28
      Caption = 'Pesquisar'
      TabOrder = 5
      OnClick = btnPesquisarClick
    end
    object btnLimparFiltro: TButton
      Left = 987
      Top = 46
      Width = 75
      Height = 28
      Caption = 'Limpar'
      TabOrder = 6
      OnClick = btnLimparFiltroClick
    end
  end
  object pnlLista: TPanel
    Left = 12
    Top = 340
    Width = 1076
    Height = 338
    BevelOuter = bvLowered
    ParentBackground = False
    TabOrder = 3
    object lblHintLista: TLabel
      Left = 12
      Top = 10
      Width = 136
      Height = 15
      Caption = 'Listagem de funcion'#225'rios.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object grdFuncionarios: TStringGrid
      Left = 12
      Top = 32
      Width = 1050
      Height = 296
      ColCount = 6
      DefaultRowHeight = 22
      FixedCols = 0
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowSelect]
      TabOrder = 0
      OnSelectCell = grdFuncionariosSelectCell
      ColWidths = (
        55
        130
        290
        280
        130
        120)
    end
  end
end
