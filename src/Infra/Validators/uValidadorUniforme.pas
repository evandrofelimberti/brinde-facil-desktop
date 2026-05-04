unit uValidadorUniforme;

interface

type
  TValidadorUniforme = class
  public
    class function TamanhoCamisetaValido(const ATamanho: string): Boolean;
    class function TamanhoCalcadoValido(ATamanho: Integer): Boolean;
  end;

implementation

uses
  uEnumTamanhos;

class function TValidadorUniforme.TamanhoCamisetaValido(const ATamanho: string): Boolean;
begin
  Result := uEnumTamanhos.TamanhoCamisetaValido(ATamanho);
end;

class function TValidadorUniforme.TamanhoCalcadoValido(ATamanho: Integer): Boolean;
begin
  Result := (ATamanho >= 34) and (ATamanho <= 48);
end;
end.
