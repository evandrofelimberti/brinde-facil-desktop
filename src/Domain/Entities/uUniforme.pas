unit uUniforme;
interface
type
  TUniforme = class
  private
    FId: Integer;
    FFuncionarioId: Integer;
    FTamanhoCamiseta: string;
    FTamanhoCalcado: Integer;
  public
    property Id: Integer read FId write FId;
    property FuncionarioId: Integer read FFuncionarioId write FFuncionarioId;
    property TamanhoCamiseta: string read FTamanhoCamiseta write FTamanhoCamiseta;
    property TamanhoCalcado: Integer read FTamanhoCalcado write FTamanhoCalcado;
  end;
implementation
end.
