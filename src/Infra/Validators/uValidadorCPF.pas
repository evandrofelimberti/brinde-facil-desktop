unit uValidadorCPF;

interface

type

  TValidadorCPF = class
  public
    class function Validar(const ACPF: string): Boolean;
    class function Formatar(const ACPF: string): string;
  end;

implementation

uses SysUtils, StrUtils;

class function TValidadorCPF.Validar(const ACPF: string): Boolean;
var
  CPF: string;
  I, Soma, Resto: Integer;
begin
  Result := False;
  CPF := StringReplace(StringReplace(ACPF, '.', '', [rfReplaceAll]), '-', '', [rfReplaceAll]);
  if Length(CPF) <> 11 then Exit;

  if CPF = StringOfChar(CPF[1], 11) then Exit;

  Soma := 0;
  for I := 1 to 9 do
    Soma := Soma + StrToInt(CPF[I]) * (11 - I);
  Resto := (Soma * 10) mod 11;
  if Resto = 10 then Resto := 0;
  if Resto <> StrToInt(CPF[10]) then Exit;

  Soma := 0;
  for I := 1 to 10 do
    Soma := Soma + StrToInt(CPF[I]) * (12 - I);
  Resto := (Soma * 10) mod 11;
  if Resto = 10 then Resto := 0;

  Result := Resto = StrToInt(CPF[11]);
end;

class function TValidadorCPF.Formatar(const ACPF: string): string;
var
  Digits: string;
begin
  Digits := StringReplace(StringReplace(ACPF, '.', '', [rfReplaceAll]), '-', '', [rfReplaceAll]);
  Result := Format('%s.%s.%s-%s', [
    Copy(Digits, 1, 3), Copy(Digits, 4, 3),
    Copy(Digits, 7, 3), Copy(Digits, 10, 2)
  ]);
end;

end.
