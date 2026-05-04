unit uFuncionarioController;

interface

uses
  uFuncionario,
  uUniforme,
  uFuncionarioService,
  Generics.Collections;

type
  TFuncionarioController = class
  private
    FService: TFuncionarioService;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Salvar(AFuncionario: TFuncionario; AUniforme: TUniforme);
    procedure Atualizar(AFuncionario: TFuncionario; AUniforme: TUniforme);
    procedure Excluir(AId: Integer);

    function BuscarPorId(AId: Integer): TFuncionario;
    function BuscarUniformePorFuncionario(AFuncionarioId: Integer): TUniforme;
    function Pesquisar(const ACpf, ANome, AEmail, ATamanhoCamiseta, ATamanhoCalcado: string): TObjectList<TFuncionario>;
  end;

implementation

constructor TFuncionarioController.Create;
begin
  inherited Create;
  FService := TFuncionarioService.Create;
end;

destructor TFuncionarioController.Destroy;
begin
  FService.Free;
  inherited;
end;

procedure TFuncionarioController.Salvar(AFuncionario: TFuncionario; AUniforme: TUniforme);
begin
  FService.Salvar(AFuncionario, AUniforme);
end;

procedure TFuncionarioController.Atualizar(AFuncionario: TFuncionario; AUniforme: TUniforme);
begin
  FService.Atualizar(AFuncionario, AUniforme);
end;

procedure TFuncionarioController.Excluir(AId: Integer);
begin
  FService.Excluir(AId);
end;


function TFuncionarioController.BuscarPorId(AId: Integer): TFuncionario;
begin
  Result := FService.BuscarPorId(AId);
end;

function TFuncionarioController.BuscarUniformePorFuncionario(AFuncionarioId: Integer): TUniforme;
begin
  Result := FService.BuscarUniformePorFuncionario(AFuncionarioId);
end;

function TFuncionarioController.Pesquisar(const ACpf, ANome, AEmail, ATamanhoCamiseta,
  ATamanhoCalcado: string): TObjectList<TFuncionario>;
begin
  Result := FService.Pesquisar(ACpf, ANome, AEmail, ATamanhoCamiseta, ATamanhoCalcado);
end;

end.
