unit uUniformeRepository;
interface
uses
  uBaseRepository,
  uUniforme,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  Generics.Collections;
type
  TUniformeRepository = class(TBaseRepository<TUniforme>)
  protected
    function GetNomeTabela: string; override;
    function GetSQLInsert: string; override;
    function GetSQLUpdate: string; override;
    procedure MapearParaQuery(AQuery: TFDQuery; AEntidade: TUniforme); override;
    function MapearParaEntidade(AQuery: TFDQuery): TUniforme; override;
  public
    function BuscarPorFuncionario(AFuncionarioId: Integer): TUniforme;
    procedure ExcluirPorFuncionario(AFuncionarioId: Integer);
    procedure SalvarOuAtualizarPorFuncionario(AUniforme: TUniforme);
    function ListarPorFuncionario(AFuncionarioId: Integer): TObjectList<TUniforme>;
  end;
implementation
function TUniformeRepository.GetNomeTabela: string;
begin
  Result := 'uniforme';
end;
function TUniformeRepository.GetSQLInsert: string;
begin
  Result :=
    'INSERT INTO uniforme (funcionario_id, tam_camiseta, tam_calcado) ' +
    'VALUES (:funcionario_id, :tam_camiseta, :tam_calcado)';
end;
function TUniformeRepository.GetSQLUpdate: string;
begin
  Result :=
    'UPDATE uniforme SET funcionario_id = :funcionario_id, tam_camiseta = :tam_camiseta, tam_calcado = :tam_calcado ' +
    'WHERE id = :id';
end;
procedure TUniformeRepository.MapearParaQuery(AQuery: TFDQuery; AEntidade: TUniforme);
begin
  AQuery.ParamByName('funcionario_id').AsInteger := AEntidade.FuncionarioId;
  AQuery.ParamByName('tam_camiseta').AsString := AEntidade.TamanhoCamiseta;
  AQuery.ParamByName('tam_calcado').AsInteger := AEntidade.TamanhoCalcado;
  if AQuery.FindParam('id') <> nil then
    AQuery.ParamByName('id').AsInteger := AEntidade.Id;
end;
function TUniformeRepository.MapearParaEntidade(AQuery: TFDQuery): TUniforme;
begin
  Result := TUniforme.Create;
  Result.Id := AQuery.FieldByName('id').AsInteger;
  Result.FuncionarioId := AQuery.FieldByName('funcionario_id').AsInteger;
  Result.TamanhoCamiseta := AQuery.FieldByName('tam_camiseta').AsString;
  Result.TamanhoCalcado := AQuery.FieldByName('tam_calcado').AsInteger;
end;
function TUniformeRepository.BuscarPorFuncionario(AFuncionarioId: Integer): TUniforme;
begin
  Result := nil;
  FQuery.SQL.Text :=
    'SELECT id, funcionario_id, tam_camiseta, tam_calcado FROM uniforme WHERE funcionario_id = :fid';
  FQuery.ParamByName('fid').AsInteger := AFuncionarioId;
  FQuery.Open;
  try
    if not FQuery.IsEmpty then
      Result := MapearParaEntidade(FQuery);
  finally
    FQuery.Close;
  end;
end;
procedure TUniformeRepository.ExcluirPorFuncionario(AFuncionarioId: Integer);
begin
  FQuery.SQL.Text := 'DELETE FROM uniforme WHERE funcionario_id = :fid';
  FQuery.ParamByName('fid').AsInteger := AFuncionarioId;
  FQuery.ExecSQL;
end;
procedure TUniformeRepository.SalvarOuAtualizarPorFuncionario(AUniforme: TUniforme);
var
  Atual: TUniforme;
begin
  Atual := BuscarPorFuncionario(AUniforme.FuncionarioId);
  try
    if Assigned(Atual) then
    begin
      AUniforme.Id := Atual.Id;
      Atualizar(AUniforme);
    end
    else
      Inserir(AUniforme);
  finally
    Atual.Free;
  end;
end;
function TUniformeRepository.ListarPorFuncionario(AFuncionarioId: Integer): TObjectList<TUniforme>;
begin
  Result := TObjectList<TUniforme>.Create(True);
  FQuery.SQL.Text :=
    'SELECT id, funcionario_id, tam_camiseta, tam_calcado FROM uniforme WHERE funcionario_id = :fid';
  FQuery.ParamByName('fid').AsInteger := AFuncionarioId;
  FQuery.Open;
  try
    while not FQuery.Eof do
    begin
      Result.Add(MapearParaEntidade(FQuery));
      FQuery.Next;
    end;
  finally
    FQuery.Close;
  end;
end;
end.
