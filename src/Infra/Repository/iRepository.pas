unit iRepository;

interface

uses
  Generics.Collections;

type
  IRepository<T: class> = interface
    ['{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}']
    procedure Inserir(AEntidade: T);
    procedure Atualizar(AEntidade: T);
    procedure Excluir(AId: Integer);
    function BuscarPorId(AId: Integer): T;
  end;

implementation

end.
