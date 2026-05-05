unit uValidadorEmail;

interface

type
  TValidadorEmail = class
  public
    class function Validar(const AEmail: string): Boolean;
  end;

implementation

uses
  System.SysUtils,
  System.RegularExpressions;

class function TValidadorEmail.Validar(const AEmail: string): Boolean;
const
  EMAIL_CARACTERES = '^[A-Za-z0-9._%%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';
begin
  Result := TRegEx.IsMatch(Trim(AEmail), EMAIL_CARACTERES);
end;

end.
