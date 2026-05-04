unit uConexao;
interface
uses
  FireDAC.Comp.Client,
  FireDAC.Phys.SQLite,
  FireDAC.Stan.Def,
  System.IOUtils,
  FireDAC.Stan.Async,
  FireDAC.Comp.UI,
  FireDAC.VCLUI.Wait,
  FireDAC.Phys.SQLiteDef,
  FireDAC.UI.Intf,
  FireDAC.DApt;

type
  TConexao = class
  private
    class var FInstancia: TConexao;
    FConexao: TFDConnection;
    constructor Create;
    procedure InicializarBanco;
  public
    class function GetInstancia: TConexao;
    function Conexao: TFDConnection;
    destructor Destroy; override;
  end;
implementation
uses
  System.SysUtils;
constructor TConexao.Create;
var
  PastaBase: string;
begin
  inherited Create;
  PastaBase := TPath.GetFullPath('..\..\..\..');
  FConexao := TFDConnection.Create(nil);
  FConexao.DriverName := 'SQLite';
  FConexao.Params.Database := PastaBase+ '\database\brindefacildb.db';
  FConexao.Params.Values['StringFormat'] := 'Unicode';
  FConexao.LoginPrompt := False;
  FConexao.Connected := True;
  InicializarBanco;
end;
procedure TConexao.InicializarBanco;
begin
  FConexao.ExecSQL(
    'CREATE TABLE IF NOT EXISTS funcionario (' +
    'id INTEGER PRIMARY KEY AUTOINCREMENT,' +
    'nome VARCHAR(100) NOT NULL,' +
    'cpf VARCHAR(14) NOT NULL UNIQUE,' +
    'email VARCHAR(100) NOT NULL,' +
    'criado_em DATETIME DEFAULT CURRENT_TIMESTAMP)'
  );
  FConexao.ExecSQL(
    'CREATE TABLE IF NOT EXISTS uniforme (' +
    'id INTEGER PRIMARY KEY AUTOINCREMENT,' +
    'funcionario_id INTEGER NOT NULL UNIQUE,' +
    'tam_camiseta VARCHAR(5) NOT NULL,' +
    'tam_calcado INTEGER NOT NULL,' +
    'criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,' +
    'FOREIGN KEY (funcionario_id) REFERENCES funcionario(id))'
  );
  FConexao.ExecSQL(
    'CREATE TABLE IF NOT EXISTS historico (' +
    'id INTEGER PRIMARY KEY AUTOINCREMENT,' +
    'funcionario_id INTEGER NOT NULL,' +
    'tabela_origem VARCHAR(50) NOT NULL,' +
    'operacao VARCHAR(10) NOT NULL,' +
    'dados_antigos TEXT,' +
    'dados_novos TEXT,' +
    'data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,' +
    'FOREIGN KEY (funcionario_id) REFERENCES funcionario(id))'
  );
end;
class function TConexao.GetInstancia: TConexao;
begin
  if not Assigned(FInstancia) then
    FInstancia := TConexao.Create;
  Result := FInstancia;
end;
function TConexao.Conexao: TFDConnection;
begin
  Result := FConexao;
end;
destructor TConexao.Destroy;
begin
  FConexao.Free;
  inherited;
end;
end.
