unit uFuncionario;
interface
type
  TFuncionario = class
  private
    FId: Integer;
    FNome: string;
    FCpf: string;
    FEmail: string;
  public
    property Id: Integer read FId write FId;
    property Nome: string read FNome write FNome;
    property Cpf: string read FCpf write FCpf;
    property Email: string read FEmail write FEmail;
  end;
implementation
end.
