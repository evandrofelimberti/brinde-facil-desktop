unit uHistoricoRepository;

interface

uses
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  uConexao;

type
  THistoricoRepository = class
  private
    FQuery: TFDQuery;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Registrar(AFuncionarioId: Integer; const ATabelaOrigem, AOperacao, ADadosAntigos, ADadosNovos: string);
    procedure Deletar(AFuncionarioId: Integer);
  end;

implementation

constructor THistoricoRepository.Create;
begin
  inherited Create;
  FQuery := TFDQuery.Create(nil);
  FQuery.Connection := TConexao.GetInstancia.Conexao;
end;

procedure THistoricoRepository.Deletar(AFuncionarioId: Integer);
begin
  FQuery.SQL.Text := 'DELETE FROM historico WHERE funcionario_id = :fid';
  FQuery.ParamByName('fid').AsInteger := AFuncionarioId;
  FQuery.ExecSQL;
end;

destructor THistoricoRepository.Destroy;
begin
  FQuery.Free;
  inherited;
end;

procedure THistoricoRepository.Registrar(AFuncionarioId: Integer; const ATabelaOrigem,
  AOperacao, ADadosAntigos, ADadosNovos: string);
begin
  FQuery.SQL.Text :=
    'INSERT INTO historico (funcionario_id, tabela_origem, operacao, dados_antigos, dados_novos) ' +
    'VALUES (:funcionario_id, :tabela_origem, :operacao, :dados_antigos, :dados_novos)';
  FQuery.ParamByName('funcionario_id').AsInteger := AFuncionarioId;
  FQuery.ParamByName('tabela_origem').AsString := ATabelaOrigem;
  FQuery.ParamByName('operacao').AsString := AOperacao;
  FQuery.ParamByName('dados_antigos').AsString := ADadosAntigos;
  FQuery.ParamByName('dados_novos').AsString := ADadosNovos;
  FQuery.ExecSQL;
end;

end.
