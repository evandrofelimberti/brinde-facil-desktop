unit uFuncionarioRepository;

interface

uses
  uBaseRepository,
  uFuncionario,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  Generics.Collections;

type
  TFuncionarioRepository = class(TBaseRepository<TFuncionario>)
  protected
    function GetNomeTabela: string; override;
    function GetSQLInsert: string; override;
    function GetSQLUpdate: string; override;
    procedure MapearParaQuery(AQuery: TFDQuery; AEntidade: TFuncionario); override;
    function MapearParaEntidade(AQuery: TFDQuery): TFuncionario; override;
  public
    function BuscarPorCpf(const ACpf: string): TFuncionario;
    function CpfJaCadastrado(const ACpf: string; AIdIgnorar: Integer = 0): Boolean;
    function Pesquisar(const ACpf, ANome, AEmail, ATamanhoCamiseta, ATamanhoCalcado: string): TObjectList<TFuncionario>;
  end;

implementation

uses
  System.SysUtils,
  System.Classes;

function TFuncionarioRepository.GetNomeTabela: string;
begin
  Result := 'funcionario';
end;

function TFuncionarioRepository.GetSQLInsert: string;
begin
  Result := 'INSERT INTO funcionario (nome, cpf, email) VALUES (:nome, :cpf, :email)';
end;

function TFuncionarioRepository.GetSQLUpdate: string;
begin
  Result := 'UPDATE funcionario SET nome = :nome, cpf = :cpf, email = :email WHERE id = :id';
end;

procedure TFuncionarioRepository.MapearParaQuery(AQuery: TFDQuery; AEntidade: TFuncionario);
begin
  AQuery.ParamByName('nome').AsString := AEntidade.Nome;
  AQuery.ParamByName('cpf').AsString := AEntidade.Cpf;
  AQuery.ParamByName('email').AsString := AEntidade.Email;
  if AQuery.FindParam('id') <> nil then
    AQuery.ParamByName('id').AsInteger := AEntidade.Id;
end;

function TFuncionarioRepository.MapearParaEntidade(AQuery: TFDQuery): TFuncionario;
begin
  Result := TFuncionario.Create;
  Result.Id := AQuery.FieldByName('id').AsInteger;
  Result.Nome := AQuery.FieldByName('nome').AsString;
  Result.Cpf := AQuery.FieldByName('cpf').AsString;
  Result.Email := AQuery.FieldByName('email').AsString;
end;

function TFuncionarioRepository.BuscarPorCpf(const ACpf: string): TFuncionario;
begin
  Result := nil;
  FQuery.SQL.Text := 'SELECT id, nome, cpf, email FROM funcionario WHERE cpf = :cpf';
  FQuery.ParamByName('cpf').AsString := ACpf;
  FQuery.Open;
  try
    if not FQuery.IsEmpty then
      Result := MapearParaEntidade(FQuery);
  finally
    FQuery.Close;
  end;
end;

function TFuncionarioRepository.CpfJaCadastrado(const ACpf: string; AIdIgnorar: Integer): Boolean;
begin
  FQuery.SQL.Text := 'SELECT COUNT(1) AS total FROM funcionario WHERE cpf = :cpf AND id <> :id';
  FQuery.ParamByName('cpf').AsString := ACpf;
  FQuery.ParamByName('id').AsInteger := AIdIgnorar;
  FQuery.Open;
  try
    Result := FQuery.FieldByName('total').AsInteger > 0;
  finally
    FQuery.Close;
  end;
end;

function TFuncionarioRepository.Pesquisar(const ACpf, ANome, AEmail, ATamanhoCamiseta,
  ATamanhoCalcado: string): TObjectList<TFuncionario>;
var
  SqlBuilder: TStringList;
begin
  Result := TObjectList<TFuncionario>.Create(True);
  SqlBuilder := TStringList.Create;
  try
    SqlBuilder.Add('SELECT f.id, f.nome, f.cpf, f.email');
    SqlBuilder.Add('FROM funcionario f');
    SqlBuilder.Add('LEFT JOIN uniforme u ON u.funcionario_id = f.id');
    SqlBuilder.Add('WHERE 1 = 1');
    if Trim(ACpf) <> '' then
      SqlBuilder.Add('AND f.cpf LIKE :cpf');
    if Trim(ANome) <> '' then
      SqlBuilder.Add('AND f.nome LIKE :nome');
    if Trim(AEmail) <> '' then
      SqlBuilder.Add('AND f.email LIKE :email');
    if Trim(ATamanhoCamiseta) <> '' then
      SqlBuilder.Add('AND u.tam_camiseta = :tam_camiseta');
    if Trim(ATamanhoCalcado) <> '' then
      SqlBuilder.Add('AND u.tam_calcado = :tam_calcado');
    SqlBuilder.Add('ORDER BY f.nome');
    FQuery.SQL.Text := SqlBuilder.Text;
    if Trim(ACpf) <> '' then
      FQuery.ParamByName('cpf').AsString := '%' + Trim(ACpf) + '%';
    if Trim(ANome) <> '' then
      FQuery.ParamByName('nome').AsString := '%' + Trim(ANome) + '%';
    if Trim(AEmail) <> '' then
      FQuery.ParamByName('email').AsString := '%' + Trim(AEmail) + '%';
    if Trim(ATamanhoCamiseta) <> '' then
      FQuery.ParamByName('tam_camiseta').AsString := Trim(ATamanhoCamiseta);
    if Trim(ATamanhoCalcado) <> '' then
      FQuery.ParamByName('tam_calcado').AsInteger := StrToIntDef(Trim(ATamanhoCalcado), 0);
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
  finally
    SqlBuilder.Free;
  end;
end;
end.
