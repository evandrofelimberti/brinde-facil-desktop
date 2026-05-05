unit frmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids,
  Vcl.Samples.Spin, Vcl.ExtCtrls, Vcl.ComCtrls, uFuncionarioController;

type
  TForm3 = class(TForm)
    pnlTopo: TPanel;
    lblTitulo: TLabel;
    pgPrincipal: TPageControl;
    tsCadastro: TTabSheet;
    tsConsulta: TTabSheet;
    lblCadastroHint: TLabel;
    gbCadastro: TGroupBox;
    lblCpf: TLabel;
    edtCpf: TEdit;
    lblNome: TLabel;
    edtNome: TEdit;
    lblEmail: TLabel;
    edtEmail: TEdit;
    lblCamiseta: TLabel;
    cbCamiseta: TComboBox;
    lblCalcado: TLabel;
    spCalcado: TSpinEdit;
    btnNovo: TButton;
    btnSalvar: TButton;
    btnExcluir: TButton;
    lblConsultaHint: TLabel;
    gbFiltros: TGroupBox;
    lblBuscaCpf: TLabel;
    edtBuscaCpf: TEdit;
    lblBuscaNome: TLabel;
    edtBuscaNome: TEdit;
    lblBuscaEmail: TLabel;
    edtBuscaEmail: TEdit;
    lblBuscaCamiseta: TLabel;
    cbBuscaCamiseta: TComboBox;
    lblBuscaCalcado: TLabel;
    edtBuscaCalcado: TEdit;
    btnPesquisar: TButton;
    btnLimparFiltro: TButton;
    pnlLista: TPanel;
    grdFuncionarios: TStringGrid;
    lblHintLista: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdFuncionariosSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure grdFuncionariosDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FController: TFuncionarioController;
    FIdSelecionado: Integer;
    procedure LimparFormulario;
    procedure CarregarGrid;
    procedure PreencherFormulario(AId: Integer);
    procedure AtualizarResumoLista(ATotal: Integer);
  public
    destructor Destroy; override;
  end;

var
  Form3: TForm3;

implementation
{$R *.dfm}

uses System.Generics.Collections, uFuncionario, uUniforme;

procedure TForm3.FormCreate(Sender: TObject);
begin
  FController := TFuncionarioController.Create;
  FIdSelecionado := 0;

  cbCamiseta.Items.Text := 'PP'#13'P'#13'M'#13'G'#13'GG'#13'XG';
  cbBuscaCamiseta.Items.Text := #13'PP'#13'P'#13'M'#13'G'#13'GG'#13'XG';
  cbBuscaCamiseta.ItemIndex := 0;

  grdFuncionarios.Cells[0, 0] := 'ID';
  grdFuncionarios.Cells[1, 0] := 'CPF';
  grdFuncionarios.Cells[2, 0] := 'Nome';
  grdFuncionarios.Cells[3, 0] := 'E-mail';
  grdFuncionarios.Cells[4, 0] := 'Camiseta';
  grdFuncionarios.Cells[5, 0] := 'Calçado';

  lblCadastroHint.Caption := 'Preencha os dados e clique em Salvar para cadastrar ou atualizar.';
  lblConsultaHint.Caption := 'Use os filtros para pesquisar e dê duplo clique na linha para editar.';
  pgPrincipal.ActivePage := tsCadastro;

  CarregarGrid;
end;

procedure TForm3.FormShow(Sender: TObject);
begin
  LimparFormulario;
  pgPrincipal.ActivePage := tsCadastro;
end;

destructor TForm3.Destroy;
begin
  FController.Free;
  inherited;
end;

procedure TForm3.LimparFormulario;
begin
  FIdSelecionado := 0;
  edtCpf.Clear;
  edtNome.Clear;
  edtEmail.Clear;
  cbCamiseta.ItemIndex := -1;
  spCalcado.Value := 34;
  edtCpf.SetFocus;
end;

procedure TForm3.CarregarGrid;
var
  Funcionarios: TObjectList<TFuncionario>;
  Funcionario: TFuncionario;
  Uniforme: TUniforme;
  Linha: Integer;
  Coluna: Integer;
begin
  Funcionarios := FController.Pesquisar(
    Trim(edtBuscaCpf.Text),
    Trim(edtBuscaNome.Text),
    Trim(edtBuscaEmail.Text),
    Trim(cbBuscaCamiseta.Text),
    Trim(edtBuscaCalcado.Text)
  );
  try
    grdFuncionarios.RowCount := 2;
    for Coluna := 0 to grdFuncionarios.ColCount - 1 do
      grdFuncionarios.Cells[Coluna, 1] := '';

    Linha := 1;
    for Funcionario in Funcionarios do
    begin
      if Linha >= grdFuncionarios.RowCount then
        grdFuncionarios.RowCount := Linha + 1;

      Uniforme := FController.BuscarUniformePorFuncionario(Funcionario.Id);
      try
        grdFuncionarios.Cells[0, Linha] := Funcionario.Id.ToString;
        grdFuncionarios.Cells[1, Linha] := Funcionario.Cpf;
        grdFuncionarios.Cells[2, Linha] := Funcionario.Nome;
        grdFuncionarios.Cells[3, Linha] := Funcionario.Email;

        if Assigned(Uniforme) then
        begin
          grdFuncionarios.Cells[4, Linha] := Uniforme.TamanhoCamiseta;
          grdFuncionarios.Cells[5, Linha] := Uniforme.TamanhoCalcado.ToString;
        end
        else
        begin
          grdFuncionarios.Cells[4, Linha] := '';
          grdFuncionarios.Cells[5, Linha] := '';
        end;
      finally
        Uniforme.Free;
      end;

      Inc(Linha);
    end;

    AtualizarResumoLista(Funcionarios.Count);
  finally
    Funcionarios.Free;
  end;
end;

procedure TForm3.AtualizarResumoLista(ATotal: Integer);
begin
  if ATotal = 1 then
    lblHintLista.Caption := '1 funcionário encontrado. Selecione a linha para carregar os dados.'
  else
    lblHintLista.Caption := Format('%d funcionários encontrados. Selecione a linha para carregar os dados.',
      [ATotal]);
end;

procedure TForm3.PreencherFormulario(AId: Integer);
var
  Funcionario: TFuncionario;
  Uniforme: TUniforme;
begin
  Funcionario := FController.BuscarPorId(AId);
  try
    if not Assigned(Funcionario) then
      Exit;

    Uniforme := FController.BuscarUniformePorFuncionario(AId);
    try
      FIdSelecionado := Funcionario.Id;
      edtCpf.Text := Funcionario.Cpf;
      edtNome.Text := Funcionario.Nome;
      edtEmail.Text := Funcionario.Email;

      if Assigned(Uniforme) then
      begin
        cbCamiseta.ItemIndex := cbCamiseta.Items.IndexOf(Uniforme.TamanhoCamiseta);
        spCalcado.Value := Uniforme.TamanhoCalcado;
      end;
    finally
      Uniforme.Free;
    end;
  finally
    Funcionario.Free;
  end;
end;

procedure TForm3.btnNovoClick(Sender: TObject);
begin
  pgPrincipal.ActivePage := tsCadastro;
  LimparFormulario;
end;

procedure TForm3.btnSalvarClick(Sender: TObject);
var
  Funcionario: TFuncionario;
  Uniforme: TUniforme;
begin
  if cbCamiseta.ItemIndex < 0 then
  begin
    ShowMessage('Selecione um tamanho de camiseta.');
    cbCamiseta.SetFocus;
    Exit;
  end;

  Funcionario := TFuncionario.Create;
  Uniforme := TUniforme.Create;
  try
    Funcionario.Id := FIdSelecionado;
    Funcionario.Cpf := Trim(edtCpf.Text);
    Funcionario.Nome := Trim(edtNome.Text);
    Funcionario.Email := Trim(edtEmail.Text);

    Uniforme.FuncionarioId := FIdSelecionado;
    Uniforme.TamanhoCamiseta := Trim(cbCamiseta.Text);
    Uniforme.TamanhoCalcado := spCalcado.Value;

    if FIdSelecionado = 0 then
      FController.Salvar(Funcionario, Uniforme)
    else
      FController.Atualizar(Funcionario, Uniforme);

    ShowMessage('Dados salvos com sucesso.');
    LimparFormulario;
    CarregarGrid;
    pgPrincipal.ActivePage := tsConsulta;
    grdFuncionarios.SetFocus;
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;

  Uniforme.Free;
  Funcionario.Free;
end;

procedure TForm3.btnExcluirClick(Sender: TObject);
begin
  if FIdSelecionado = 0 then
  begin
    ShowMessage('Selecione um registro para excluir.');
    Exit;
  end;

  if MessageDlg('Confirma a exclusão do funcionário selecionado?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin
    try
      FController.Excluir(FIdSelecionado);
      ShowMessage('Registro excluído com sucesso.');
      LimparFormulario;
      CarregarGrid;
      pgPrincipal.ActivePage := tsConsulta;
      grdFuncionarios.SetFocus;
    except
      on E: Exception do
        ShowMessage(E.Message);
    end;
  end;
end;

procedure TForm3.btnPesquisarClick(Sender: TObject);
begin
  CarregarGrid;
end;

procedure TForm3.btnLimparFiltroClick(Sender: TObject);
begin
  edtBuscaCpf.Clear;
  edtBuscaNome.Clear;
  edtBuscaEmail.Clear;
  edtBuscaCalcado.Clear;
  cbBuscaCamiseta.ItemIndex := 0;
  CarregarGrid;
  edtBuscaCpf.SetFocus;
end;

procedure TForm3.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Shift <> [] then
    Exit;

  if Key = VK_RETURN then
  begin
    Key := 0;
    CarregarGrid;
  end
  else if Key = VK_ESCAPE then
  begin
    Key := 0;
    btnLimparFiltroClick(Sender);
  end;
end;

procedure TForm3.grdFuncionariosSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
var
  Id: Integer;
begin
  if ARow < 1 then
    Exit;

  Id := StrToIntDef(grdFuncionarios.Cells[0, ARow], 0);
  if Id > 0 then
    PreencherFormulario(Id);
end;

procedure TForm3.grdFuncionariosDblClick(Sender: TObject);
begin
  if FIdSelecionado = 0 then
    Exit;

  pgPrincipal.ActivePage := tsCadastro;
  edtNome.SetFocus;
end;

end.
