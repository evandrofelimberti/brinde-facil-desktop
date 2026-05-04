unit uEnumTamanhos;

interface

type
  TTamanhoCamiseta = (tcPP, tcP, tcM, tcG, tcGG, tcXG);

  TTamanhoCamisetaHelper = record helper for TTamanhoCamiseta
    function ConverterTamanhoParaString: string;
    class function ConverterParaTamanhoCamiseta(const AValor: string): TTamanhoCamiseta; static;
  end;

const
  TAMANHOS_CAMISETA: array[TTamanhoCamiseta] of string = ('PP', 'P', 'M', 'G', 'GG', 'XG');

function TamanhoCamisetaValido(const AValor: string): Boolean;

implementation

uses
  System.SysUtils;

function TTamanhoCamisetaHelper.ConverterTamanhoParaString: string;
begin
  Result := TAMANHOS_CAMISETA[Self];
end;

class function TTamanhoCamisetaHelper.ConverterParaTamanhoCamiseta(const AValor: string): TTamanhoCamiseta;
var
  Tamanho: TTamanhoCamiseta;
begin
  for Tamanho := Low(TTamanhoCamiseta) to High(TTamanhoCamiseta) do
    if SameText(TAMANHOS_CAMISETA[Tamanho], Trim(AValor)) then
      Exit(Tamanho);

  raise EConvertError.CreateFmt('Tamanho de camiseta inválido: %s', [AValor]);
end;

function TamanhoCamisetaValido(const AValor: string): Boolean;
var
  Tamanho: TTamanhoCamiseta;
begin
  Result := False;
  for Tamanho := Low(TTamanhoCamiseta) to High(TTamanhoCamiseta) do
    if SameText(TAMANHOS_CAMISETA[Tamanho], Trim(AValor)) then
      Exit(True);
end;

end.
