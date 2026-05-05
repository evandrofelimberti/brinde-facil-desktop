object Form3: TForm3
  Left = 0
  Top = 0
  Caption = 'Brinde F'#225'cil - Gest'#227'o de Brindes para Funcion'#225'rios'
  ClientHeight = 700
  ClientWidth = 1120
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
    Width = 1120
    Height = 72
    Align = alTop
    BevelOuter = bvNone
    Color = 15395562
    ParentBackground = False
    TabOrder = 0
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
  object pgPrincipal: TPageControl
    Left = 0
    Top = 72
    Width = 1120
    Height = 628
    ActivePage = tsCadastro
    Align = alClient
    TabOrder = 1
    object tsCadastro: TTabSheet
      Caption = 'Cadastro'
      object lblCadastroHint: TLabel
        Left = 16
        Top = 14
        Width = 0
        Height = 15
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGrayText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object gbCadastro: TGroupBox
        Left = 16
        Top = 36
        Width = 1078
        Height = 286
        Anchors = [akLeft, akTop, akRight]
        Caption = ' Dados do Funcion'#225'rio e Uniforme '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object lblCpf: TLabel
          Left = 24
          Top = 35
          Width = 20
          Height = 15
          Caption = 'CPF'
        end
        object lblNome: TLabel
          Left = 226
          Top = 35
          Width = 33
          Height = 15
          Caption = 'Nome'
        end
        object lblEmail: TLabel
          Left = 24
          Top = 93
          Width = 34
          Height = 15
          Caption = 'E-mail'
        end
        object lblCamiseta: TLabel
          Left = 786
          Top = 35
          Width = 77
          Height = 15
          Caption = 'Tam. Camiseta'
        end
        object lblCalcado: TLabel
          Left = 916
          Top = 35
          Width = 71
          Height = 15
          Caption = 'Tam. Cal'#231'ado'
        end
        object edtCpf: TEdit
          Left = 24
          Top = 55
          Width = 190
          Height = 23
          TabOrder = 0
        end
        object edtNome: TEdit
          Left = 226
          Top = 55
          Width = 548
          Height = 23
          TabOrder = 1
        end
        object edtEmail: TEdit
          Left = 24
          Top = 113
          Width = 750
          Height = 23
          TabOrder = 2
        end
        object cbCamiseta: TComboBox
          Left = 786
          Top = 55
          Width = 118
          Height = 23
          Style = csDropDownList
          TabOrder = 3
        end
        object spCalcado: TSpinEdit
          Left = 916
          Top = 55
          Width = 114
          Height = 24
          MaxValue = 48
          MinValue = 34
          TabOrder = 4
          Value = 34
        end
        object btnNovo: TButton
          Left = 24
          Top = 200
          Width = 110
          Height = 30
          Caption = 'Novo'
          TabOrder = 5
          OnClick = btnNovoClick
        end
        object btnSalvar: TButton
          Left = 142
          Top = 200
          Width = 110
          Height = 30
          Caption = 'Salvar'
          Default = True
          TabOrder = 6
          OnClick = btnSalvarClick
        end
        object btnExcluir: TButton
          Left = 260
          Top = 200
          Width = 110
          Height = 30
          Caption = 'Excluir'
          TabOrder = 7
          OnClick = btnExcluirClick
        end
      end
    end
    object tsConsulta: TTabSheet
      Caption = 'Consulta de Funcion'#225'rios'
      ImageIndex = 1
      object lblConsultaHint: TLabel
        Left = 16
        Top = 14
        Width = 0
        Height = 15
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGrayText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object gbFiltros: TGroupBox
        Left = 16
        Top = 36
        Width = 1078
        Height = 132
        Anchors = [akLeft, akTop, akRight]
        Caption = ' Filtros de Pesquisa '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object lblBuscaCpf: TLabel
          Left = 16
          Top = 30
          Width = 20
          Height = 15
          Caption = 'CPF'
        end
        object lblBuscaNome: TLabel
          Left = 178
          Top = 30
          Width = 33
          Height = 15
          Caption = 'Nome'
        end
        object lblBuscaEmail: TLabel
          Left = 452
          Top = 30
          Width = 34
          Height = 15
          Caption = 'E-mail'
        end
        object lblBuscaCamiseta: TLabel
          Left = 686
          Top = 30
          Width = 77
          Height = 15
          Caption = 'Tam. Camiseta'
        end
        object lblBuscaCalcado: TLabel
          Left = 812
          Top = 30
          Width = 71
          Height = 15
          Caption = 'Tam. Cal'#231'ado'
        end
        object edtBuscaCpf: TEdit
          Left = 16
          Top = 50
          Width = 150
          Height = 23
          TabOrder = 0
          OnKeyDown = edtFiltroKeyDown
        end
        object edtBuscaNome: TEdit
          Left = 178
          Top = 50
          Width = 262
          Height = 23
          TabOrder = 1
          OnKeyDown = edtFiltroKeyDown
        end
        object edtBuscaEmail: TEdit
          Left = 452
          Top = 50
          Width = 222
          Height = 23
          TabOrder = 2
          OnKeyDown = edtFiltroKeyDown
        end
        object cbBuscaCamiseta: TComboBox
          Left = 686
          Top = 50
          Width = 114
          Height = 23
          Style = csDropDownList
          TabOrder = 3
          OnKeyDown = edtFiltroKeyDown
        end
        object edtBuscaCalcado: TEdit
          Left = 812
          Top = 50
          Width = 88
          Height = 23
          NumbersOnly = True
          TabOrder = 4
          OnKeyDown = edtFiltroKeyDown
        end
        object btnPesquisar: TButton
          Left = 912
          Top = 48
          Width = 78
          Height = 28
          Caption = 'Pesquisar'
          TabOrder = 5
          OnClick = btnPesquisarClick
        end
        object btnLimparFiltro: TButton
          Left = 998
          Top = 48
          Width = 64
          Height = 28
          Caption = 'Limpar'
          TabOrder = 6
          OnClick = btnLimparFiltroClick
        end
      end
      object pnlLista: TPanel
        Left = 16
        Top = 176
        Width = 1078
        Height = 415
        Anchors = [akLeft, akTop, akRight, akBottom]
        BevelOuter = bvLowered
        ParentBackground = False
        TabOrder = 1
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
          Top = 34
          Width = 1054
          Height = 370
          Anchors = [akLeft, akTop, akRight, akBottom]
          ColCount = 6
          DefaultRowHeight = 22
          FixedCols = 0
          RowCount = 2
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowSelect, goColSizing]
          TabOrder = 0
          OnDblClick = grdFuncionariosDblClick
          OnSelectCell = grdFuncionariosSelectCell
          ColWidths = (
            55
            150
            305
            295
            120
            105)
        end
      end
    end
  end
end
