unit uBaseRepository;

interface

uses
  iRepository,
  uConexao,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  Generics.Collections,
  SysUtils;

type
  TBaseRepository<T: class, constructor> = class(TInterfacedObject, IRepository<T>)
  protected
    FConexao: TFDConnection;
    FQuery: TFDQuery;

    function GetNomeTabela: string; virtual; abstract;
    function GetSQLInsert: string; virtual; abstract;
    function GetSQLUpdate: string; virtual; abstract;

    procedure MapearParaQuery(AQuery: TFDQuery; AEntidade: T); virtual; abstract;
    function MapearParaEntidade(AQuery: TFDQuery): T; virtual; abstract;

  public
    constructor Create;
    destructor Destroy; override;

    procedure Inserir(AEntidade: T);
    procedure Atualizar(AEntidade: T);
    procedure Excluir(AId: Integer);
    function BuscarPorId(AId: Integer): T;
  end;

implementation

{ TBaseRepository<T> }

constructor TBaseRepository<T>.Create;
begin
  inherited Create;
  FConexao := TConexao.GetInstancia.Conexao;

  FQuery := TFDQuery.Create(nil);
  FQuery.Connection := FConexao;
end;

destructor TBaseRepository<T>.Destroy;
begin
  FQuery.Free;
  inherited;
end;

procedure TBaseRepository<T>.Inserir(AEntidade: T);
begin
  FQuery.SQL.Text := GetSQLInsert;
  MapearParaQuery(FQuery, AEntidade);
  FQuery.ExecSQL;
end;

procedure TBaseRepository<T>.Atualizar(AEntidade: T);
begin
  FQuery.SQL.Text := GetSQLUpdate;
  MapearParaQuery(FQuery, AEntidade);
  FQuery.ExecSQL;
end;

procedure TBaseRepository<T>.Excluir(AId: Integer);
begin
  FQuery.SQL.Text := Format('DELETE FROM %s WHERE id = :id', [GetNomeTabela]);
  FQuery.ParamByName('id').AsInteger := AId;
  FQuery.ExecSQL;
end;

function TBaseRepository<T>.BuscarPorId(AId: Integer): T;
begin
  Result := nil;
  FQuery.SQL.Text := Format('SELECT * FROM %s WHERE id = :id', [GetNomeTabela]);
  FQuery.ParamByName('id').AsInteger := AId;
  FQuery.Open;
  try
    if not FQuery.IsEmpty then
      Result := MapearParaEntidade(FQuery);
  finally
    FQuery.Close;
  end;
end;


end.
