unit uFuncionarioService;

interface

uses
  uFuncionario,
  uUniforme,
  uFuncionarioRepository,
  uUniformeRepository,
  uHistoricoRepository,
  Generics.Collections;

type
  TFuncionarioService = class
  private
    FFuncionarioRepository: TFuncionarioRepository;
    FUniformeRepository: TUniformeRepository;
    FHistoricoRepository: THistoricoRepository;
    procedure ValidarFuncionario(AFuncionario: TFuncionario; AIdIgnorar: Integer = 0);
    procedure ValidarUniforme(AUniforme: TUniforme);
    procedure RegistrarHistorico(AFuncionarioId: Integer; const AOperacao, ADadosAntigos, ADadosNovos: string);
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

uses
  System.SysUtils,
  System.RegularExpressions,
  uValidadorCPF,
  uValidadorUniforme;

constructor TFuncionarioService.Create;
begin
  inherited Create;
  FFuncionarioRepository := TFuncionarioRepository.Create;
  FUniformeRepository := TUniformeRepository.Create;
  FHistoricoRepository := THistoricoRepository.Create;
end;

destructor TFuncionarioService.Destroy;
begin
  FHistoricoRepository.Free;
  FUniformeRepository.Free;
  FFuncionarioRepository.Free;
  inherited;
end;

procedure TFuncionarioService.ValidarFuncionario(AFuncionario: TFuncionario; AIdIgnorar: Integer);
const
  EMAIL_CARACTERES = '^[A-Za-z0-9._%%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';
begin
  if not Assigned(AFuncionario) then
    raise EArgumentException.Create('Funcionário não informado.');

  if Trim(AFuncionario.Nome) = '' then
    raise EArgumentException.Create('Nome do funcionário é obrigatório.');

  if not TValidadorCPF.Validar(AFuncionario.Cpf) then
    raise EArgumentException.Create('CPF inválido.');

  AFuncionario.Cpf := TValidadorCPF.Formatar(AFuncionario.Cpf);

  if Trim(AFuncionario.Email) = '' then
    raise EArgumentException.Create('E-mail é obrigatório.');

  if not TRegEx.IsMatch(Trim(AFuncionario.Email), EMAIL_CARACTERES) then
    raise EArgumentException.Create('E-mail inválido.');

  if FFuncionarioRepository.CpfJaCadastrado(AFuncionario.Cpf, AIdIgnorar) then
    raise EArgumentException.Create('Já existe funcionário cadastrado com este CPF.');
end;

procedure TFuncionarioService.ValidarUniforme(AUniforme: TUniforme);
begin
  if not Assigned(AUniforme) then
    raise EArgumentException.Create('Dados de uniforme não informados.');

  if not TValidadorUniforme.TamanhoCamisetaValido(AUniforme.TamanhoCamiseta) then
    raise EArgumentException.Create('Tamanho de camiseta inválido. Use PP, P, M, G, GG ou XG.');

  if not TValidadorUniforme.TamanhoCalcadoValido(AUniforme.TamanhoCalcado) then
    raise EArgumentException.Create('Tamanho de calçado inválido. Use valores entre 34 e 48.');
end;

procedure TFuncionarioService.RegistrarHistorico(AFuncionarioId: Integer; const AOperacao,
  ADadosAntigos, ADadosNovos: string);
begin
  FHistoricoRepository.Registrar(AFuncionarioId, 'funcionario', AOperacao, ADadosAntigos, ADadosNovos);
end;

procedure TFuncionarioService.Salvar(AFuncionario: TFuncionario; AUniforme: TUniforme);
var
  funcionario: TFuncionario;
begin
  ValidarFuncionario(AFuncionario);
  ValidarUniforme(AUniforme);

  FFuncionarioRepository.Inserir(AFuncionario);

  funcionario := FFuncionarioRepository.BuscarPorCpf(AFuncionario.Cpf);
  try
    if not Assigned(funcionario) then
      raise Exception.Create('Falha ao obter funcionário após cadastro.');

    AUniforme.FuncionarioId := funcionario.Id;
    FUniformeRepository.SalvarOuAtualizarPorFuncionario(AUniforme);
    RegistrarHistorico(funcionario.Id, 'INSERT', '', 'Cadastro incluído');
  finally
    funcionario.Free;
  end;
end;

procedure TFuncionarioService.Atualizar(AFuncionario: TFuncionario; AUniforme: TUniforme);
var
  Atual: TFuncionario;
begin
  ValidarFuncionario(AFuncionario, AFuncionario.Id);
  ValidarUniforme(AUniforme);

  Atual := FFuncionarioRepository.BuscarPorId(AFuncionario.Id);
  try
    if not Assigned(Atual) then
      raise EArgumentException.Create('Funcionário não encontrado para atualização.');

    FFuncionarioRepository.Atualizar(AFuncionario);
    AUniforme.FuncionarioId := AFuncionario.Id;
    FUniformeRepository.SalvarOuAtualizarPorFuncionario(AUniforme);
    RegistrarHistorico(AFuncionario.Id, 'UPDATE', Atual.Nome, AFuncionario.Nome);
  finally
    Atual.Free;
  end;
end;

procedure TFuncionarioService.Excluir(AId: Integer);
var
  Atual: TFuncionario;
begin
  Atual := FFuncionarioRepository.BuscarPorId(AId);
  try
    if not Assigned(Atual) then
      raise EArgumentException.Create('Funcionário não encontrado para exclusão.');

    FUniformeRepository.ExcluirPorFuncionario(AId);
    FHistoricoRepository.Deletar(AId);
    FFuncionarioRepository.Excluir(AId);

  finally
    Atual.Free;
  end;
end;

function TFuncionarioService.BuscarPorId(AId: Integer): TFuncionario;
begin
  Result := FFuncionarioRepository.BuscarPorId(AId);
end;

function TFuncionarioService.BuscarUniformePorFuncionario(AFuncionarioId: Integer): TUniforme;
begin
  Result := FUniformeRepository.BuscarPorFuncionario(AFuncionarioId);
end;


function TFuncionarioService.Pesquisar(const ACpf, ANome, AEmail, ATamanhoCamiseta,
  ATamanhoCalcado: string): TObjectList<TFuncionario>;
begin
  Result := FFuncionarioRepository.Pesquisar(ACpf, ANome, AEmail, ATamanhoCamiseta, ATamanhoCalcado);
end;

end.
